import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_helpers.dart';

/// Protected endpoints for managing recurring subscriptions and recording renewals.
class SubscriptionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all subscriptions owned by the authenticated user, ordered by renewal date.
  Future<List<Subscription>> listSubscriptions(Session session) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    return Subscription.db.find(
      session,
      where: (s) => s.ownerId.equals(ownerId),
      orderBy: (s) => s.nextRenewalDate,
    );
  }

  /// Creates a new recurring subscription.
  Future<Subscription> createSubscription(
    Session session, {
    required String name,
    required int amountCents,
    required BillingCycle billingCycle,
    required TransactionCategory category,
    required DateTime nextRenewalDate,
    String? notes,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final validName = PulseHelpers.validateNonEmptyText(
      name,
      'Subscription name',
    );
    final validAmount = PulseHelpers.validatePositiveAmount(
      amountCents,
      'Amount',
    );
    final cleanNotes = notes?.trim();

    final created = await Subscription.db.insertRow(
      session,
      Subscription(
        ownerId: ownerId,
        name: validName,
        amountCents: validAmount,
        billingCycle: billingCycle,
        category: category,
        nextRenewalDate: nextRenewalDate.toUtc(),
        isActive: true,
        notes: (cleanNotes == null || cleanNotes.isEmpty) ? null : cleanNotes,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'subscription_created',
      entityId: created.id,
      message: 'Added subscription: $validName',
    );

    return created;
  }

  /// Toggles whether a subscription is active.
  Future<Subscription> toggleSubscription(
    Session session, {
    required int id,
    required bool isActive,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await Subscription.db.findFirstRow(
      session,
      where: (s) => s.id.equals(id) & s.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Subscription not found.',
        code: 'NOT_FOUND',
      );
    }

    final updated = await Subscription.db.updateRow(
      session,
      existing.copyWith(isActive: isActive),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'subscription_updated',
      entityId: updated.id,
      message:
          '${existing.name} ${isActive ? 'resumed' : 'paused'}',
    );

    return updated;
  }

  /// Atomically records a renewal expense transaction and advances nextRenewalDate.
  Future<Subscription> paySubscriptionRenewal(
    Session session,
    int id,
  ) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await Subscription.db.findFirstRow(
      session,
      where: (s) => s.id.equals(id) & s.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Subscription not found.',
        code: 'NOT_FOUND',
      );
    }

    final updated = await session.db.transaction((transaction) async {
      await LedgerTransaction.db.insertRow(
        session,
        LedgerTransaction(
          ownerId: ownerId,
          title: '${existing.name} (${existing.billingCycle.name} renewal)',
          amountCents: existing.amountCents,
          type: TransactionType.expense,
          category: existing.category,
          accountName: 'Main Account',
          occurredAt: DateTime.now().toUtc(),
          isRecurring: true,
          linkedSubscriptionId: existing.id,
          note: existing.notes,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      final nextDate = PulseHelpers.advanceRenewalDate(
        existing.nextRenewalDate,
        existing.billingCycle,
      );
      return Subscription.db.updateRow(
        session,
        existing.copyWith(nextRenewalDate: nextDate),
        transaction: transaction,
      );
    });

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'subscription_paid',
      entityId: updated.id,
      message: 'Recorded renewal payment for ${existing.name}',
    );

    return updated;
  }

  /// Deletes a subscription owned by the authenticated user.
  Future<bool> deleteSubscription(Session session, int id) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await Subscription.db.findFirstRow(
      session,
      where: (s) => s.id.equals(id) & s.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Subscription not found.',
        code: 'NOT_FOUND',
      );
    }

    await Subscription.db.deleteRow(session, existing);

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'subscription_deleted',
      entityId: id,
      message: 'Deleted subscription: ${existing.name}',
    );

    return true;
  }
}
