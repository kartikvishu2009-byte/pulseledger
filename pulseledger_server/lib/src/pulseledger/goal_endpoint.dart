import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_helpers.dart';

/// Protected endpoints for savings goals and atomic goal contributions.
class GoalEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all savings goals owned by the authenticated user.
  Future<List<SavingsGoal>> listGoals(Session session) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    return SavingsGoal.db.find(
      session,
      where: (g) => g.ownerId.equals(ownerId),
      orderBy: (g) => g.createdAt.desc(),
    );
  }

  /// Creates a new savings goal.
  Future<SavingsGoal> createGoal(
    Session session, {
    required String name,
    required int targetCents,
    int initialSavedCents = 0,
    DateTime? deadline,
    String colorHex = '#10B981',
    String iconKey = 'savings',
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final validName = PulseHelpers.validateNonEmptyText(name, 'Goal name');
    final validTarget = PulseHelpers.validatePositiveAmount(
      targetCents,
      'Target amount',
    );
    if (initialSavedCents < 0) {
      throw PulseException(
        message: 'Initial saved amount cannot be negative.',
        code: 'VALIDATION_ERROR',
      );
    }

    final created = await SavingsGoal.db.insertRow(
      session,
      SavingsGoal(
        ownerId: ownerId,
        name: validName,
        targetCents: validTarget,
        savedCents: initialSavedCents,
        deadline: deadline?.toUtc(),
        colorHex: colorHex.trim().isEmpty ? '#10B981' : colorHex.trim(),
        iconKey: iconKey.trim().isEmpty ? 'savings' : iconKey.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'goal_created',
      entityId: created.id,
      message: 'Created goal: $validName',
    );

    return created;
  }

  /// Atomically contributes funds to a goal and records a linked savings transaction.
  Future<SavingsGoal> contributeToGoal(
    Session session, {
    required int id,
    required int amountCents,
    String? note,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final validAmount = PulseHelpers.validatePositiveAmount(
      amountCents,
      'Contribution amount',
    );

    final existing = await SavingsGoal.db.findFirstRow(
      session,
      where: (g) => g.id.equals(id) & g.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Savings goal not found.',
        code: 'NOT_FOUND',
      );
    }

    final updated = await session.db.transaction((transaction) async {
      await LedgerTransaction.db.insertRow(
        session,
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Contribution: ${existing.name}',
          amountCents: validAmount,
          type: TransactionType.expense,
          category: TransactionCategory.savings,
          accountName: 'Main Account',
          occurredAt: DateTime.now().toUtc(),
          isRecurring: false,
          linkedGoalId: existing.id,
          note: note?.trim().isEmpty == true ? null : note?.trim(),
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      return SavingsGoal.db.updateRow(
        session,
        existing.copyWith(savedCents: existing.savedCents + validAmount),
        transaction: transaction,
      );
    });

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'goal_contributed',
      entityId: updated.id,
      message: 'Added contribution to ${existing.name}',
    );

    return updated;
  }

  /// Deletes a savings goal owned by the authenticated user.
  Future<bool> deleteGoal(Session session, int id) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await SavingsGoal.db.findFirstRow(
      session,
      where: (g) => g.id.equals(id) & g.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Savings goal not found.',
        code: 'NOT_FOUND',
      );
    }

    await SavingsGoal.db.deleteRow(session, existing);

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'goal_deleted',
      entityId: id,
      message: 'Deleted goal: ${existing.name}',
    );

    return true;
  }
}
