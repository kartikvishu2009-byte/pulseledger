import 'package:pulseledger_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given PulseLedger authenticated endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    final userAUuid = const Uuid().v4();
    final userBUuid = const Uuid().v4();

    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userAUuid, {}),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userBUuid, {}),
    );

    test('blocks unauthenticated access to protected endpoints', () async {
      await expectLater(
        () => endpoints.transaction.listTransactions(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.dashboard.getSummary(
          sessionBuilder,
          forceRefresh: false,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.budget.listBudgetStatuses(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('enforces strict user isolation on transactions and exports CSV', () async {
      final now = DateTime.utc(2027, 1, 10);
      final txA = await endpoints.transaction.createTransaction(
        userA,
        title: 'User A Salary',
        amountCents: 500000,
        type: TransactionType.income,
        category: TransactionCategory.salary,
        occurredAt: now,
        accountName: 'Checking',
        note: 'Paycheck, Jan',
        isRecurring: false,
      );

      await endpoints.transaction.createTransaction(
        userB,
        title: 'User B Coffee',
        amountCents: 650,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        occurredAt: now,
        accountName: 'Main Account',
        isRecurring: false,
      );

      final listA = await endpoints.transaction.listTransactions(
        userA,
        monthKey: '2027-01',
      );
      expect(listA.length, 1);
      expect(listA.first.title, 'User A Salary');

      final listB = await endpoints.transaction.listTransactions(
        userB,
        monthKey: '2027-01',
      );
      expect(listB.length, 1);
      expect(listB.first.title, 'User B Coffee');

      // User B cannot delete User A's transaction.
      await expectLater(
        () => endpoints.transaction.deleteTransaction(userB, txA.id!),
        throwsA(isA<PulseException>()),
      );

      // CSV escapes commas cleanly.
      final csv = await endpoints.transaction.exportCsv(
        userA,
        monthKey: '2027-01',
      );
      expect(csv, contains('Date,Title,Type,Category,Amount,Account,Recurring,Note'));
      expect(csv, contains('"Paycheck, Jan"'));
    });

    test('validates invalid amounts and month keys', () async {
      await expectLater(
        () => endpoints.transaction.createTransaction(
          userA,
          title: 'Bad Entry',
          amountCents: 0,
          type: TransactionType.expense,
          category: TransactionCategory.other,
          occurredAt: DateTime.utc(2027, 1, 5),
          accountName: 'Main Account',
          isRecurring: false,
        ),
        throwsA(isA<PulseException>()),
      );

      await expectLater(
        () => endpoints.dashboard.getSummary(
          userA,
          monthKey: '2027-99',
          forceRefresh: false,
        ),
        throwsA(isA<PulseException>()),
      );
    });

    test('computes budget utilization statuses accurately', () async {
      await endpoints.budget.upsertBudget(
        userA,
        category: TransactionCategory.food,
        monthKey: '2027-01',
        limitCents: 50000,
        alertThresholdPercent: 80,
      );

      await endpoints.transaction.createTransaction(
        userA,
        title: 'Groceries',
        amountCents: 42000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        occurredAt: DateTime.utc(2027, 1, 8),
        accountName: 'Main Account',
        isRecurring: false,
      );

      var statuses = await endpoints.budget.listBudgetStatuses(
        userA,
        monthKey: '2027-01',
      );
      expect(statuses.single.status, 'warning');
      expect(statuses.single.spentCents, 42000);
      expect(statuses.single.remainingCents, 8000);

      await endpoints.transaction.createTransaction(
        userA,
        title: 'Dinner Party',
        amountCents: 12000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        occurredAt: DateTime.utc(2027, 1, 15),
        accountName: 'Main Account',
        isRecurring: false,
      );

      statuses = await endpoints.budget.listBudgetStatuses(
        userA,
        monthKey: '2027-01',
      );
      expect(statuses.single.status, 'exceeded');
      expect(statuses.single.remainingCents, -4000);
    });

    test(
      'subscription renewal atomically logs transaction and advances date',
      () async {
        final renewal = DateTime.utc(2027, 1, 31);
        final sub = await endpoints.subscription.createSubscription(
          userA,
          name: 'Cloud Pro',
          amountCents: 2900,
          billingCycle: BillingCycle.monthly,
          category: TransactionCategory.subscriptions,
          nextRenewalDate: renewal,
        );

        final paid = await endpoints.subscription.paySubscriptionRenewal(
          userA,
          sub.id!,
        );
        expect(paid.nextRenewalDate.toUtc().year, 2027);
        expect(paid.nextRenewalDate.toUtc().month, 2);
        expect(paid.nextRenewalDate.toUtc().day, 28);

        final txs = await endpoints.transaction.listTransactions(userA);
        expect(
          txs.any((t) => t.linkedSubscriptionId == sub.id && t.amountCents == 2900),
          isTrue,
        );
      },
    );

    test(
      'goal contribution atomically updates saved total and creates linked transaction',
      () async {
        final goal = await endpoints.goal.createGoal(
          userA,
          name: 'Laptop Fund',
          targetCents: 200000,
          initialSavedCents: 50000,
          colorHex: '#10B981',
          iconKey: 'laptop',
        );

        final updated = await endpoints.goal.contributeToGoal(
          userA,
          id: goal.id!,
          amountCents: 25000,
          note: 'Monthly deposit',
        );
        expect(updated.savedCents, 75000);

        final txs = await endpoints.transaction.listTransactions(userA);
        expect(
          txs.any((t) => t.linkedGoalId == goal.id && t.amountCents == 25000),
          isTrue,
        );
      },
    );

    test('dashboard summary caches results and invalidates on mutation', () async {
      await endpoints.dashboard.seedSampleData(userA);

      final first = await endpoints.dashboard.getSummary(
        userA,
        monthKey: '2027-01',
        forceRefresh: false,
      );
      expect(first.cacheHit, isFalse);
      expect(first.sixMonthTrend.length, 6);
      expect(first.totalGoalTargetCents, greaterThan(0));

      final second = await endpoints.dashboard.getSummary(
        userA,
        monthKey: '2027-01',
        forceRefresh: false,
      );
      expect(second.cacheHit, isTrue);

      await endpoints.transaction.createTransaction(
        userA,
        title: 'Fresh Bonus',
        amountCents: 100000,
        type: TransactionType.income,
        category: TransactionCategory.salary,
        occurredAt: DateTime.utc(2027, 1, 18),
        accountName: 'Main Account',
        isRecurring: false,
      );

      final afterMutation = await endpoints.dashboard.getSummary(
        userA,
        monthKey: '2027-01',
        forceRefresh: false,
      );
      expect(afterMutation.cacheHit, isFalse);
      expect(
        afterMutation.monthlyIncomeCents,
        first.monthlyIncomeCents + 100000,
      );
    });
  });
}
