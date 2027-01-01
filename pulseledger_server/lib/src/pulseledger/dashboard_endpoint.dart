import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_helpers.dart';

/// Protected dashboard analytics, Redis-backed caching, preferences, demo seeding,
/// and real-time update streaming for PulseLedger.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Computes (or retrieves from Redis/Serverpod cache) the monthly dashboard summary.
  Future<DashboardSummary> getSummary(
    Session session, {
    String? monthKey,
    bool forceRefresh = false,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final normalizedMonth = PulseHelpers.normalizeMonthKey(monthKey);
    final cacheKey = PulseHelpers.summaryCacheKey(ownerId, normalizedMonth);
    final cacheSource = PulseHelpers.isRedisEnabled(session)
        ? 'redis'
        : 'serverpod_cache';

    if (!forceRefresh) {
      try {
        final cached = await session.caches.global.get<DashboardSummary>(
          cacheKey,
        );
        if (cached != null) {
          return cached.copyWith(cacheHit: true, cacheSource: cacheSource);
        }
      } catch (e, st) {
        session.log(
          'Cache read error: $e',
          level: LogLevel.warning,
          stackTrace: st,
        );
      }
    }

    final allTx = await LedgerTransaction.db.find(
      session,
      where: (t) => t.ownerId.equals(ownerId),
    );
    final budgets = await CategoryBudget.db.find(
      session,
      where: (b) =>
          b.ownerId.equals(ownerId) & b.monthKey.equals(normalizedMonth),
    );
    final subscriptions = await Subscription.db.find(
      session,
      where: (s) => s.ownerId.equals(ownerId) & s.isActive.equals(true),
      orderBy: (s) => s.nextRenewalDate,
    );
    final goals = await SavingsGoal.db.find(
      session,
      where: (g) => g.ownerId.equals(ownerId),
    );

    final start = PulseHelpers.monthStartUtc(normalizedMonth);
    final end = PulseHelpers.monthEndUtc(normalizedMonth);

    var totalBalanceCents = 0;
    var monthlyIncomeCents = 0;
    var monthlyExpenseCents = 0;
    final categoryTotals = <TransactionCategory, int>{};
    final trendKeys = PulseHelpers.trailingMonthKeys(normalizedMonth, 6);
    final trendIncome = <String, int>{for (final k in trendKeys) k: 0};
    final trendExpense = <String, int>{for (final k in trendKeys) k: 0};

    for (final tx in allTx) {
      final signed = tx.type == TransactionType.income
          ? tx.amountCents
          : -tx.amountCents;
      totalBalanceCents += signed;

      final txUtc = tx.occurredAt.toUtc();
      if (!txUtc.isBefore(start) && txUtc.isBefore(end)) {
        if (tx.type == TransactionType.income) {
          monthlyIncomeCents += tx.amountCents;
        } else {
          monthlyExpenseCents += tx.amountCents;
          categoryTotals[tx.category] =
              (categoryTotals[tx.category] ?? 0) + tx.amountCents;
        }
      }

      final txMonth = PulseHelpers.formatMonthKey(txUtc);
      if (trendIncome.containsKey(txMonth)) {
        if (tx.type == TransactionType.income) {
          trendIncome[txMonth] = trendIncome[txMonth]! + tx.amountCents;
        } else {
          trendExpense[txMonth] = trendExpense[txMonth]! + tx.amountCents;
        }
      }
    }

    final netCashflowCents = monthlyIncomeCents - monthlyExpenseCents;
    final savingsRate = monthlyIncomeCents <= 0
        ? 0.0
        : double.parse(
            ((netCashflowCents / monthlyIncomeCents) * 100.0).toStringAsFixed(1),
          );

    // Category spending breakdown sorted descending.
    final breakdown = categoryTotals.entries.map((entry) {
      final share = monthlyExpenseCents == 0
          ? 0.0
          : (entry.value / monthlyExpenseCents) * 100.0;
      return CategoryBreakdown(
        category: entry.key,
        spentCents: entry.value,
        sharePercent: double.parse(share.toStringAsFixed(1)),
      );
    }).toList()
      ..sort((a, b) => b.spentCents.compareTo(a.spentCents));

    // Budget alerts (warning or exceeded).
    final budgetAlerts = budgets
        .map((b) {
          final spent = categoryTotals[b.category] ?? 0;
          final pct = b.limitCents == 0 ? 0.0 : (spent / b.limitCents) * 100.0;
          final status = pct >= 100
              ? 'exceeded'
              : (pct >= b.alertThresholdPercent ? 'warning' : 'ok');
          return BudgetStatus(
            budget: b,
            spentCents: spent,
            remainingCents: b.limitCents - spent,
            utilizationPercent: double.parse(pct.toStringAsFixed(1)),
            status: status,
          );
        })
        .where((s) => s.status != 'ok')
        .toList()
      ..sort((a, b) => b.utilizationPercent.compareTo(a.utilizationPercent));

    // Subscription burn rate & upcoming renewals in the next 14 days.
    var monthlyBurn = 0;
    final now = DateTime.now().toUtc();
    final soonCutoff = now.add(const Duration(days: 14));
    final upcoming = <Subscription>[];
    for (final sub in subscriptions) {
      monthlyBurn += PulseHelpers.monthlyEquivalentCents(
        sub.amountCents,
        sub.billingCycle,
      );
      final renewalUtc = sub.nextRenewalDate.toUtc();
      if (!renewalUtc.isAfter(soonCutoff)) {
        upcoming.add(sub);
      }
    }

    final sixMonthTrend = trendKeys.map((k) {
      final inc = trendIncome[k] ?? 0;
      final exp = trendExpense[k] ?? 0;
      return MonthlyCashflowPoint(
        monthKey: k,
        incomeCents: inc,
        expenseCents: exp,
        netCents: inc - exp,
      );
    }).toList();

    var totalGoalSaved = 0;
    var totalGoalTarget = 0;
    for (final g in goals) {
      totalGoalSaved += g.savedCents;
      totalGoalTarget += g.targetCents;
    }

    final summary = DashboardSummary(
      monthKey: normalizedMonth,
      totalBalanceCents: totalBalanceCents,
      monthlyIncomeCents: monthlyIncomeCents,
      monthlyExpenseCents: monthlyExpenseCents,
      netCashflowCents: netCashflowCents,
      savingsRatePercent: savingsRate,
      monthlySubscriptionBurnCents: monthlyBurn,
      annualSubscriptionBurnCents: monthlyBurn * 12,
      upcomingRenewalsCount: upcoming.length,
      upcomingRenewals: upcoming.take(5).toList(),
      budgetAlerts: budgetAlerts,
      categoryBreakdown: breakdown,
      sixMonthTrend: sixMonthTrend,
      totalGoalSavedCents: totalGoalSaved,
      totalGoalTargetCents: totalGoalTarget,
      cacheHit: false,
      cacheSource: cacheSource,
      generatedAt: now,
    );

    try {
      await session.caches.global.put(
        cacheKey,
        summary,
        lifetime: PulseHelpers.summaryCacheTtl,
        group: PulseHelpers.summaryGroupKey(ownerId),
      );
    } catch (e, st) {
      session.log(
        'Cache write error: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
    }

    return summary;
  }

  /// Gets (or creates with defaults) the authenticated user's preferences.
  Future<UserPreference> getPreferences(Session session) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await UserPreference.db.findFirstRow(
      session,
      where: (p) => p.ownerId.equals(ownerId),
    );
    if (existing != null) return existing;

    return UserPreference.db.insertRow(
      session,
      UserPreference(
        ownerId: ownerId,
        displayName: 'PulseLedger User',
        currency: CurrencyCode.usd,
        monthlyIncomeTargetCents: 500000,
        darkModeEnabled: false,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Updates the authenticated user's preferences.
  Future<UserPreference> updatePreferences(
    Session session, {
    required String displayName,
    required CurrencyCode currency,
    required int monthlyIncomeTargetCents,
    required bool darkModeEnabled,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final validName = PulseHelpers.validateNonEmptyText(
      displayName,
      'Display name',
      maxLength: 80,
    );
    if (monthlyIncomeTargetCents < 0) {
      throw PulseException(
        message: 'Income target cannot be negative.',
        code: 'VALIDATION_ERROR',
      );
    }

    final existing = await getPreferences(session);
    final updated = await UserPreference.db.updateRow(
      session,
      existing.copyWith(
        displayName: validName,
        currency: currency,
        monthlyIncomeTargetCents: monthlyIncomeTargetCents,
        darkModeEnabled: darkModeEnabled,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'preferences_updated',
      entityId: updated.id,
      message: 'Preferences updated',
    );
    return updated;
  }

  /// Seeds realistic demo finance data for the current user so charts & alerts light up.
  Future<int> seedSampleData(Session session) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final now = DateTime.now().toUtc();
    final currentMonth = PulseHelpers.formatMonthKey(now);
    final months = PulseHelpers.trailingMonthKeys(currentMonth, 6);

    final txRows = <LedgerTransaction>[];
    for (var i = 0; i < months.length; i++) {
      final start = PulseHelpers.monthStartUtc(months[i]);
      final salaryBase = 520000 + (i == months.length - 1 ? 30000 : i * 8000);
      final freelanceAmount = 75000 + (i % 3) * 28000;

      txRows.addAll([
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Monthly Salary',
          amountCents: salaryBase,
          type: TransactionType.income,
          category: TransactionCategory.salary,
          accountName: 'Checking',
          occurredAt: start.add(const Duration(days: 0)),
          isRecurring: true,
          note: 'Primary payroll deposit',
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Product Design Sprint',
          amountCents: freelanceAmount,
          type: TransactionType.income,
          category: TransactionCategory.freelance,
          accountName: 'Checking',
          occurredAt: start.add(const Duration(days: 11)),
          isRecurring: false,
          note: 'Side client milestone',
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Apartment Rent',
          amountCents: 165000,
          type: TransactionType.expense,
          category: TransactionCategory.housing,
          accountName: 'Checking',
          occurredAt: start.add(const Duration(days: 2)),
          isRecurring: true,
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Groceries & Market',
          amountCents: 46000 + (i % 2) * 9500,
          type: TransactionType.expense,
          category: TransactionCategory.food,
          accountName: 'Credit Card',
          occurredAt: start.add(const Duration(days: 6)),
          isRecurring: false,
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'City Transit & Rides',
          amountCents: 18500 + (i % 3) * 3200,
          type: TransactionType.expense,
          category: TransactionCategory.transport,
          accountName: 'Credit Card',
          occurredAt: start.add(const Duration(days: 9)),
          isRecurring: false,
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Electricity & Fiber Internet',
          amountCents: 14200,
          type: TransactionType.expense,
          category: TransactionCategory.utilities,
          accountName: 'Checking',
          occurredAt: start.add(const Duration(days: 13)),
          isRecurring: true,
          createdAt: now,
        ),
        LedgerTransaction(
          ownerId: ownerId,
          title: 'Dining & Weekend Outings',
          amountCents: 24500 + (i == months.length - 1 ? 14000 : 0),
          type: TransactionType.expense,
          category: TransactionCategory.entertainment,
          accountName: 'Credit Card',
          occurredAt: start.add(const Duration(days: 15)),
          isRecurring: false,
          createdAt: now,
        ),
      ]);
    }

    await LedgerTransaction.db.insert(session, txRows);

    // Seed budgets for the current month (ignore duplicates if already set).
    final desiredBudgets = <TransactionCategory, int>{
      TransactionCategory.housing: 170000,
      TransactionCategory.food: 50000,
      TransactionCategory.transport: 25000,
      TransactionCategory.entertainment: 30000,
      TransactionCategory.utilities: 18000,
      TransactionCategory.subscriptions: 12000,
    };

    for (final entry in desiredBudgets.entries) {
      final exists = await CategoryBudget.db.findFirstRow(
        session,
        where: (b) =>
            b.ownerId.equals(ownerId) &
            b.category.equals(entry.key) &
            b.monthKey.equals(currentMonth),
      );
      if (exists == null) {
        await CategoryBudget.db.insertRow(
          session,
          CategoryBudget(
            ownerId: ownerId,
            category: entry.key,
            monthKey: currentMonth,
            limitCents: entry.value,
            alertThresholdPercent: 80,
            updatedAt: now,
          ),
        );
      }
    }

    final existingSubs = await Subscription.db.find(
      session,
      where: (s) => s.ownerId.equals(ownerId),
    );
    if (existingSubs.isEmpty) {
      await Subscription.db.insert(session, [
        Subscription(
          ownerId: ownerId,
          name: 'Cloud Hosting Pro',
          amountCents: 2900,
          billingCycle: BillingCycle.monthly,
          category: TransactionCategory.subscriptions,
          nextRenewalDate: now.add(const Duration(days: 4)),
          isActive: true,
          notes: 'Side-project server infrastructure',
          createdAt: now,
        ),
        Subscription(
          ownerId: ownerId,
          name: 'Music & Podcasts Plus',
          amountCents: 1199,
          billingCycle: BillingCycle.monthly,
          category: TransactionCategory.entertainment,
          nextRenewalDate: now.add(const Duration(days: 9)),
          isActive: true,
          createdAt: now,
        ),
        Subscription(
          ownerId: ownerId,
          name: 'Fitness Studio Membership',
          amountCents: 4900,
          billingCycle: BillingCycle.monthly,
          category: TransactionCategory.health,
          nextRenewalDate: now.add(const Duration(days: 19)),
          isActive: true,
          createdAt: now,
        ),
        Subscription(
          ownerId: ownerId,
          name: 'Annual Productivity Suite',
          amountCents: 11900,
          billingCycle: BillingCycle.yearly,
          category: TransactionCategory.subscriptions,
          nextRenewalDate: now.add(const Duration(days: 112)),
          isActive: true,
          createdAt: now,
        ),
      ]);
    }

    final existingGoals = await SavingsGoal.db.find(
      session,
      where: (g) => g.ownerId.equals(ownerId),
    );
    if (existingGoals.isEmpty) {
      await SavingsGoal.db.insert(session, [
        SavingsGoal(
          ownerId: ownerId,
          name: 'Emergency Reserve',
          targetCents: 1200000,
          savedCents: 745000,
          deadline: now.add(const Duration(days: 180)),
          colorHex: '#10B981',
          iconKey: 'savings',
          createdAt: now,
        ),
        SavingsGoal(
          ownerId: ownerId,
          name: 'Kyoto Autumn Trip',
          targetCents: 350000,
          savedCents: 215000,
          deadline: now.add(const Duration(days: 135)),
          colorHex: '#6366F1',
          iconKey: 'flight',
          createdAt: now,
        ),
        SavingsGoal(
          ownerId: ownerId,
          name: 'Workstation Upgrade',
          targetCents: 240000,
          savedCents: 98000,
          deadline: now.add(const Duration(days: 90)),
          colorHex: '#F59E0B',
          iconKey: 'laptop',
          createdAt: now,
        ),
      ]);
    }

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'sample_data_seeded',
      message: 'Seeded sample financial history',
    );

    return txRows.length;
  }

  /// Removes all financial records belonging to the authenticated user.
  Future<bool> clearAllUserData(Session session) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    await session.db.transaction((tx) async {
      await LedgerTransaction.db.deleteWhere(
        session,
        where: (t) => t.ownerId.equals(ownerId),
        transaction: tx,
      );
      await CategoryBudget.db.deleteWhere(
        session,
        where: (b) => b.ownerId.equals(ownerId),
        transaction: tx,
      );
      await Subscription.db.deleteWhere(
        session,
        where: (s) => s.ownerId.equals(ownerId),
        transaction: tx,
      );
      await SavingsGoal.db.deleteWhere(
        session,
        where: (g) => g.ownerId.equals(ownerId),
        transaction: tx,
      );
    });

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'data_cleared',
      message: 'Cleared all PulseLedger records',
    );
    return true;
  }

  /// Real-time Serverpod stream emitting updates whenever this user's data changes.
  Stream<LiveUpdateEvent> watchUpdates(Session session) async* {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final stream = session.messages.createStream<LiveUpdateEvent>(
      PulseHelpers.userChannel(ownerId),
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
