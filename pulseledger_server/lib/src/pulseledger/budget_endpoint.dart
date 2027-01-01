import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_helpers.dart';

/// Protected endpoints for monthly category budgets and live utilization alerts.
class BudgetEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns all category budgets and computed spend status for [monthKey].
  Future<List<BudgetStatus>> listBudgetStatuses(
    Session session, {
    String? monthKey,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final normalizedMonth = PulseHelpers.normalizeMonthKey(monthKey);
    final start = PulseHelpers.monthStartUtc(normalizedMonth);
    final end = PulseHelpers.monthEndUtc(normalizedMonth);

    final budgets = await CategoryBudget.db.find(
      session,
      where: (b) => b.ownerId.equals(ownerId) & b.monthKey.equals(normalizedMonth),
      orderBy: (b) => b.category,
    );

    if (budgets.isEmpty) return [];

    final monthExpenses = await LedgerTransaction.db.find(
      session,
      where: (t) =>
          t.ownerId.equals(ownerId) &
          t.type.equals(TransactionType.expense) &
          (t.occurredAt >= start) &
          (t.occurredAt < end),
    );

    final spendByCategory = <TransactionCategory, int>{};
    for (final tx in monthExpenses) {
      spendByCategory[tx.category] =
          (spendByCategory[tx.category] ?? 0) + tx.amountCents;
    }

    final statuses = budgets.map((budget) {
      final spent = spendByCategory[budget.category] ?? 0;
      final remaining = budget.limitCents - spent;
      final pct = budget.limitCents == 0
          ? 0.0
          : (spent / budget.limitCents) * 100.0;
      final status = pct >= 100
          ? 'exceeded'
          : (pct >= budget.alertThresholdPercent ? 'warning' : 'ok');

      return BudgetStatus(
        budget: budget,
        spentCents: spent,
        remainingCents: remaining,
        utilizationPercent: double.parse(pct.toStringAsFixed(1)),
        status: status,
      );
    }).toList();

    statuses.sort(
      (a, b) => b.utilizationPercent.compareTo(a.utilizationPercent),
    );
    return statuses;
  }

  /// Creates or updates a user's budget limit for a given category and month.
  Future<CategoryBudget> upsertBudget(
    Session session, {
    required TransactionCategory category,
    required String monthKey,
    required int limitCents,
    int alertThresholdPercent = 80,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final normalizedMonth = PulseHelpers.normalizeMonthKey(monthKey);
    final validLimit = PulseHelpers.validatePositiveAmount(
      limitCents,
      'Budget limit',
    );
    if (alertThresholdPercent < 10 || alertThresholdPercent > 100) {
      throw PulseException(
        message: 'Alert threshold must be between 10% and 100%.',
        code: 'VALIDATION_ERROR',
      );
    }

    final existing = await CategoryBudget.db.findFirstRow(
      session,
      where: (b) =>
          b.ownerId.equals(ownerId) &
          b.category.equals(category) &
          b.monthKey.equals(normalizedMonth),
    );

    final now = DateTime.now().toUtc();
    final CategoryBudget saved;
    if (existing != null) {
      saved = await CategoryBudget.db.updateRow(
        session,
        existing.copyWith(
          limitCents: validLimit,
          alertThresholdPercent: alertThresholdPercent,
          updatedAt: now,
        ),
      );
    } else {
      saved = await CategoryBudget.db.insertRow(
        session,
        CategoryBudget(
          ownerId: ownerId,
          category: category,
          monthKey: normalizedMonth,
          limitCents: validLimit,
          alertThresholdPercent: alertThresholdPercent,
          updatedAt: now,
        ),
      );
    }

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'budget_changed',
      entityId: saved.id,
      message: 'Updated ${category.name} budget for $normalizedMonth',
    );

    return saved;
  }

  /// Deletes a budget owned by the authenticated user.
  Future<bool> deleteBudget(Session session, int id) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await CategoryBudget.db.findFirstRow(
      session,
      where: (b) => b.id.equals(id) & b.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(message: 'Budget not found.', code: 'NOT_FOUND');
    }

    await CategoryBudget.db.deleteRow(session, existing);

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'budget_deleted',
      entityId: id,
      message: 'Removed ${existing.category.name} budget',
    );

    return true;
  }
}
