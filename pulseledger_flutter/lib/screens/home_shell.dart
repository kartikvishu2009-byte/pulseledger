import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pulseledger_client/pulseledger_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../utils/formatters.dart';
import '../widgets/charts.dart';
import '../widgets/dialogs.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.onThemeChanged});

  final void Function(bool darkMode) onThemeChanged;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;
  String _monthKey = PulseFormatters.monthKeyFromDate(DateTime.now());
  bool _loading = true;
  String? _error;

  UserPreference? _preferences;
  DashboardSummary? _summary;
  List<LedgerTransaction> _transactions = [];
  List<BudgetStatus> _budgets = [];
  List<Subscription> _subscriptions = [];
  List<SavingsGoal> _goals = [];

  // Filters
  final _searchCtrl = TextEditingController();
  TransactionType? _filterType;
  TransactionCategory? _filterCategory;

  // Live streaming
  StreamSubscription<LiveUpdateEvent>? _liveSub;
  bool _liveConnected = false;

  CurrencyCode get _currency => _preferences?.currency ?? CurrencyCode.usd;

  @override
  void initState() {
    super.initState();
    _loadAll();
    _connectLiveStream();
  }

  @override
  void dispose() {
    _liveSub?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _connectLiveStream() {
    _liveSub?.cancel();
    try {
      final stream = client.dashboard.watchUpdates();
      setState(() => _liveConnected = true);
      _liveSub = stream.listen(
        (event) {
          if (!mounted) return;
          _loadAll(silent: true);
        },
        onError: (_) {
          if (!mounted) return;
          setState(() => _liveConnected = false);
        },
        onDone: () {
          if (!mounted) return;
          setState(() => _liveConnected = false);
        },
      );
    } catch (_) {
      _liveConnected = false;
    }
  }

  Future<void> _loadAll({bool silent = false, bool forceRefresh = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final prefsFuture = client.dashboard.getPreferences();
      final summaryFuture = client.dashboard.getSummary(
        monthKey: _monthKey,
        forceRefresh: forceRefresh,
      );
      final txFuture = client.transaction.listTransactions(
        monthKey: _monthKey,
        type: _filterType,
        category: _filterCategory,
        search: _searchCtrl.text.trim(),
      );
      final budgetFuture = client.budget.listBudgetStatuses(
        monthKey: _monthKey,
      );
      final subFuture = client.subscription.listSubscriptions();
      final goalFuture = client.goal.listGoals();

      final results = await Future.wait<dynamic>([
        prefsFuture,
        summaryFuture,
        txFuture,
        budgetFuture,
        subFuture,
        goalFuture,
      ]);

      if (!mounted) return;
      final prefs = results[0] as UserPreference;
      widget.onThemeChanged(prefs.darkModeEnabled);

      setState(() {
        _preferences = prefs;
        _summary = results[1] as DashboardSummary;
        _transactions = results[2] as List<LedgerTransaction>;
        _budgets = results[3] as List<BudgetStatus>;
        _subscriptions = results[4] as List<Subscription>;
        _goals = results[5] as List<SavingsGoal>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _refreshTransactions() async {
    try {
      final txs = await client.transaction.listTransactions(
        monthKey: _monthKey,
        type: _filterType,
        category: _filterCategory,
        search: _searchCtrl.text.trim(),
      );
      if (!mounted) return;
      setState(() => _transactions = txs);
    } catch (e) {
      _toast('Failed to filter transactions: $e', isError: true);
    }
  }

  void _toast(String message, {bool isError = false}) {
    if (!mounted) return;
    final cs = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? cs.errorContainer : null,
      ),
    );
  }

  Future<void> _changeMonth(int delta) async {
    setState(() {
      _monthKey = PulseFormatters.shiftMonthKey(_monthKey, delta);
    });
    await _loadAll();
  }

  Future<void> _openNewTransaction({LedgerTransaction? existing}) async {
    await showTransactionDialog(
      context,
      currency: _currency,
      existing: existing,
      onSave: ({
        required title,
        required amountCents,
        required type,
        required category,
        required occurredAt,
        required accountName,
        note,
        required isRecurring,
      }) async {
        if (existing == null) {
          await client.transaction.createTransaction(
            title: title,
            amountCents: amountCents,
            type: type,
            category: category,
            occurredAt: occurredAt,
            accountName: accountName,
            note: note,
            isRecurring: isRecurring,
          );
          _toast('Transaction added');
        } else {
          await client.transaction.updateTransaction(
            id: existing.id!,
            title: title,
            amountCents: amountCents,
            type: type,
            category: category,
            occurredAt: occurredAt,
            accountName: accountName,
            note: note,
            isRecurring: isRecurring,
          );
          _toast('Transaction updated');
        }
        await _loadAll(silent: true);
      },
    );
  }

  Future<void> _exportCsv() async {
    try {
      final csv = await client.transaction.exportCsv(
        monthKey: _monthKey,
        type: _filterType,
        category: _filterCategory,
      );
      await Clipboard.setData(ClipboardData(text: csv));
      _toast('CSV exported & copied to clipboard (${_transactions.length} rows)');
    } catch (e) {
      _toast('CSV export failed: $e', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 860;
    final cs = Theme.of(context).colorScheme;

    const destinations = [
      (icon: Icons.dashboard_rounded, label: 'Overview'),
      (icon: Icons.receipt_long_rounded, label: 'Ledger'),
      (icon: Icons.pie_chart_rounded, label: 'Budgets'),
      (icon: Icons.autorenew_rounded, label: 'Subscriptions'),
      (icon: Icons.flag_rounded, label: 'Goals'),
    ];

    final body = _loading && _summary == null
        ? const Center(child: CircularProgressIndicator())
        : _error != null && _summary == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.cloud_off_rounded, size: 48, color: cs.error),
                      const SizedBox(height: 12),
                      Text(
                        'Unable to load PulseLedger',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(_error!, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: _loadAll,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            : IndexedStack(
                index: _selectedIndex,
                children: [
                  _buildOverviewTab(),
                  _buildTransactionsTab(),
                  _buildBudgetsTab(),
                  _buildSubscriptionsTab(),
                  _buildGoalsAndSettingsTab(),
                ],
              );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.auto_graph_rounded,
                size: 20,
                color: cs.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'PulseLedger',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            if (isWide) ...[
              const SizedBox(width: 12),
              _StatusChip(
                icon: _liveConnected ? Icons.circle : Icons.sync_disabled,
                color: _liveConnected
                    ? const Color(0xFF10B981)
                    : cs.outline,
                label: _liveConnected ? 'Live Sync' : 'Offline Sync',
              ),
              if (_summary != null) ...[
                const SizedBox(width: 8),
                _StatusChip(
                  icon: Icons.bolt_rounded,
                  color: _summary!.cacheHit
                      ? const Color(0xFF6366F1)
                      : cs.secondary,
                  label:
                      '${_summary!.cacheSource == 'redis' ? 'Redis' : 'Cache'} ${_summary!.cacheHit ? 'HIT' : 'FRESH'}',
                ),
              ],
            ],
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Previous month',
            onPressed: () => _changeMonth(-1),
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          Center(
            child: Text(
              PulseFormatters.monthLabel(_monthKey),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          IconButton(
            tooltip: 'Next month',
            onPressed: () => _changeMonth(1),
            icon: const Icon(Icons.chevron_right_rounded),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => _loadAll(forceRefresh: true),
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (idx) =>
                      setState(() => _selectedIndex = idx),
                  labelType: NavigationRailLabelType.all,
                  destinations: destinations
                      .map(
                        (d) => NavigationRailDestination(
                          icon: Icon(d.icon),
                          label: Text(d.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (idx) =>
                  setState(() => _selectedIndex = idx),
              destinations: destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon),
                      label: d.label,
                    ),
                  )
                  .toList(),
            ),
      floatingActionButton: _selectedIndex <= 1
          ? FloatingActionButton.extended(
              onPressed: () => _openNewTransaction(),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Entry'),
            )
          : null,
    );
  }

  Widget _buildOverviewTab() {
    final s = _summary!;
    final isWide = MediaQuery.sizeOf(context).width >= 960;
    final cs = Theme.of(context).colorScheme;
    final isEmpty = s.totalBalanceCents == 0 &&
        s.monthlyIncomeCents == 0 &&
        s.monthlyExpenseCents == 0 &&
        _transactions.isEmpty;

    return RefreshIndicator(
      onRefresh: () => _loadAll(forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (isEmpty)
            Card(
              color: cs.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to PulseLedger!',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Add your first transaction or load realistic 6-month demo data to explore charts & alerts.',
                        ),
                      ],
                    ),
                    FilledButton.icon(
                      onPressed: () async {
                        await client.dashboard.seedSampleData();
                        _toast('Loaded 6 months of demo data!');
                        await _loadAll(forceRefresh: true);
                      },
                      icon: const Icon(Icons.auto_awesome_rounded),
                      label: const Text('Load Demo Data'),
                    ),
                  ],
                ),
              ),
            ),
          if (isEmpty) const SizedBox(height: 16),

          // KPI row
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900
                  ? 4
                  : (constraints.maxWidth >= 520 ? 2 : 1);
              final cardWidth =
                  (constraints.maxWidth - (cols - 1) * 14) / cols;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: _KpiCard(
                      label: 'Total Balance',
                      value: PulseFormatters.money(
                        s.totalBalanceCents,
                        _currency,
                      ),
                      icon: Icons.account_balance_wallet_rounded,
                      accent: const Color(0xFF4F46E5),
                      subtitle: 'All-time net ledger',
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _KpiCard(
                      label: 'Monthly Income',
                      value: PulseFormatters.money(
                        s.monthlyIncomeCents,
                        _currency,
                      ),
                      icon: Icons.south_west_rounded,
                      accent: const Color(0xFF10B981),
                      subtitle: PulseFormatters.monthLabel(_monthKey),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _KpiCard(
                      label: 'Monthly Expenses',
                      value: PulseFormatters.money(
                        s.monthlyExpenseCents,
                        _currency,
                      ),
                      icon: Icons.north_east_rounded,
                      accent: const Color(0xFFF43F5E),
                      subtitle:
                          'Burn: ${PulseFormatters.money(s.monthlySubscriptionBurnCents, _currency)}/mo subs',
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _KpiCard(
                      label: 'Savings Rate',
                      value: '${s.savingsRatePercent.toStringAsFixed(1)}%',
                      icon: Icons.savings_rounded,
                      accent: s.netCashflowCents >= 0
                          ? const Color(0xFF0EA5E9)
                          : const Color(0xFFF59E0B),
                      subtitle:
                          'Net ${PulseFormatters.money(s.netCashflowCents, _currency, signed: true)}',
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),

          // Charts section
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: _trendCard(s)),
                const SizedBox(width: 16),
                Expanded(flex: 4, child: _donutCard(s)),
              ],
            )
          else ...[
            _trendCard(s),
            const SizedBox(height: 16),
            _donutCard(s),
          ],
          const SizedBox(height: 18),

          // Alerts + Upcoming Renewals
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _alertsCard(s)),
                const SizedBox(width: 16),
                Expanded(child: _renewalsCard(s)),
              ],
            )
          else ...[
            _alertsCard(s),
            const SizedBox(height: 16),
            _renewalsCard(s),
          ],
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _trendCard(DashboardSummary s) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '6-Month Cashflow Trend',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            CashflowTrendChart(points: s.sixMonthTrend, currency: _currency),
          ],
        ),
      ),
    );
  }

  Widget _donutCard(DashboardSummary s) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category Breakdown',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            CategoryDonutChart(
              items: s.categoryBreakdown,
              totalExpenseCents: s.monthlyExpenseCents,
              currency: _currency,
            ),
          ],
        ),
      ),
    );
  }

  Widget _alertsCard(DashboardSummary s) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                Text(
                  'Budget Alerts (${s.budgetAlerts.length})',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (s.budgetAlerts.isEmpty)
              const Text('All active budgets are comfortably within limit.')
            else
              ...s.budgetAlerts.map((b) {
                final isOver = b.status == 'exceeded';
                final color =
                    isOver ? const Color(0xFFEF4444) : const Color(0xFFF59E0B);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            PulseFormatters.categoryLabel(b.budget.category),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const Spacer(),
                          Text(
                            '${b.utilizationPercent.toStringAsFixed(0)}% used',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: (b.utilizationPercent / 100.0).clamp(0.0, 1.0),
                        color: color,
                        borderRadius: BorderRadius.circular(8),
                        minHeight: 8,
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _renewalsCard(DashboardSummary s) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.event_repeat_rounded, color: Color(0xFF6366F1)),
                const SizedBox(width: 8),
                Text(
                  'Upcoming Renewals (14d)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (s.upcomingRenewals.isEmpty)
              const Text('No subscriptions renewing in the next 14 days.')
            else
              ...s.upcomingRenewals.map(
                (sub) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: PulseFormatters.categoryColor(sub.category)
                        .withValues(alpha: 0.16),
                    child: Icon(
                      PulseFormatters.categoryIcon(sub.category),
                      color: PulseFormatters.categoryColor(sub.category),
                      size: 18,
                    ),
                  ),
                  title: Text(
                    sub.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    'Due ${PulseFormatters.shortDate(sub.nextRenewalDate)} • ${sub.billingCycle.name}',
                  ),
                  trailing: Text(
                    PulseFormatters.money(sub.amountCents, _currency),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 280,
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Search title, note, account...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchCtrl.text.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _searchCtrl.clear();
                            _refreshTransactions();
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
                onChanged: (_) => _refreshTransactions(),
              ),
            ),
            SegmentedButton<TransactionType?>(
              segments: const [
                ButtonSegment(value: null, label: Text('All')),
                ButtonSegment(
                  value: TransactionType.income,
                  label: Text('Income'),
                ),
                ButtonSegment(
                  value: TransactionType.expense,
                  label: Text('Expense'),
                ),
              ],
              selected: {_filterType},
              onSelectionChanged: (sel) {
                setState(() => _filterType = sel.first);
                _refreshTransactions();
              },
            ),
            SizedBox(
              width: 190,
              child: DropdownButtonFormField<TransactionCategory?>(
                initialValue: _filterCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('All')),
                  ...TransactionCategory.values.map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(PulseFormatters.categoryLabel(c)),
                    ),
                  ),
                ],
                onChanged: (v) {
                  setState(() => _filterCategory = v);
                  _refreshTransactions();
                },
              ),
            ),
            OutlinedButton.icon(
              onPressed: _transactions.isEmpty ? null : _exportCsv,
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text('Copy CSV'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_transactions.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text('No transactions match the current filter.'),
              ),
            ),
          )
        else
          Card(
            child: Column(
              children: _transactions.map((tx) {
                final isIncome = tx.type == TransactionType.income;
                final color = PulseFormatters.categoryColor(tx.category);
                return Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: color.withValues(alpha: 0.16),
                        child: Icon(
                          PulseFormatters.categoryIcon(tx.category),
                          color: color,
                          size: 20,
                        ),
                      ),
                      title: Row(
                        children: [
                          Flexible(
                            child: Text(
                              tx.title,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (tx.isRecurring) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.repeat_rounded, size: 14),
                          ],
                        ],
                      ),
                      subtitle: Text(
                        '${PulseFormatters.categoryLabel(tx.category)} • ${tx.accountName} • ${PulseFormatters.shortDate(tx.occurredAt)}${tx.note != null ? ' • ${tx.note}' : ''}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            PulseFormatters.money(
                              isIncome ? tx.amountCents : -tx.amountCents,
                              _currency,
                              signed: true,
                            ),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: isIncome
                                  ? const Color(0xFF10B981)
                                  : Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit',
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            onPressed: () => _openNewTransaction(existing: tx),
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            icon: const Icon(Icons.delete_outline, size: 18),
                            onPressed: () async {
                              await client.transaction.deleteTransaction(tx.id!);
                              _toast('Transaction deleted');
                              await _loadAll(silent: true);
                            },
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildBudgetsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Monthly Budgets • ${PulseFormatters.monthLabel(_monthKey)}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () async {
                await showBudgetDialog(
                  context,
                  currency: _currency,
                  monthKey: _monthKey,
                  onSave: ({
                    required category,
                    required limitCents,
                    required alertThresholdPercent,
                  }) async {
                    await client.budget.upsertBudget(
                      category: category,
                      monthKey: _monthKey,
                      limitCents: limitCents,
                      alertThresholdPercent: alertThresholdPercent,
                    );
                    _toast('Budget saved');
                    await _loadAll(silent: true);
                  },
                );
              },
              icon: const Icon(Icons.add_rounded),
              label: const Text('Set Budget'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_budgets.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'No budgets configured for this month yet. Click "Set Budget" to start tracking.',
                ),
              ),
            ),
          )
        else
          ..._budgets.map((status) {
            final color = status.status == 'exceeded'
                ? const Color(0xFFEF4444)
                : status.status == 'warning'
                    ? const Color(0xFFF59E0B)
                    : const Color(0xFF10B981);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          PulseFormatters.categoryIcon(status.budget.category),
                          color: PulseFormatters.categoryColor(
                            status.budget.category,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            PulseFormatters.categoryLabel(
                              status.budget.category,
                            ),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Chip(
                          label: Text(
                            status.status.toUpperCase(),
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                          backgroundColor: color.withValues(alpha: 0.14),
                          side: BorderSide.none,
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          onPressed: () async {
                            await showBudgetDialog(
                              context,
                              currency: _currency,
                              monthKey: _monthKey,
                              existing: status,
                              onSave: ({
                                required category,
                                required limitCents,
                                required alertThresholdPercent,
                              }) async {
                                await client.budget.upsertBudget(
                                  category: category,
                                  monthKey: _monthKey,
                                  limitCents: limitCents,
                                  alertThresholdPercent: alertThresholdPercent,
                                );
                                _toast('Budget updated');
                                await _loadAll(silent: true);
                              },
                            );
                          },
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () async {
                            await client.budget.deleteBudget(status.budget.id!);
                            _toast('Budget removed');
                            await _loadAll(silent: true);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: (status.utilizationPercent / 100.0).clamp(0.0, 1.0),
                      color: color,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${PulseFormatters.money(status.spentCents, _currency)} spent of ${PulseFormatters.money(status.budget.limitCents, _currency)}',
                        ),
                        Text(
                          status.remainingCents >= 0
                              ? '${PulseFormatters.money(status.remainingCents, _currency)} left'
                              : '${PulseFormatters.money(-status.remainingCents, _currency)} over',
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildSubscriptionsTab() {
    final s = _summary!;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Recurring Subscriptions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () async {
                await showSubscriptionDialog(
                  context,
                  currency: _currency,
                  onSave: ({
                    required name,
                    required amountCents,
                    required cycle,
                    required category,
                    required nextRenewalDate,
                    notes,
                  }) async {
                    await client.subscription.createSubscription(
                      name: name,
                      amountCents: amountCents,
                      billingCycle: cycle,
                      category: category,
                      nextRenewalDate: nextRenewalDate,
                      notes: notes,
                    );
                    _toast('Subscription added');
                    await _loadAll(silent: true);
                  },
                );
              },
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Subscription'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _KpiCard(
                label: 'Monthly Burn',
                value: PulseFormatters.money(
                  s.monthlySubscriptionBurnCents,
                  _currency,
                ),
                icon: Icons.calendar_month_rounded,
                accent: const Color(0xFF6366F1),
                subtitle: 'Normalized active spend',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _KpiCard(
                label: 'Annualized Cost',
                value: PulseFormatters.money(
                  s.annualSubscriptionBurnCents,
                  _currency,
                ),
                icon: Icons.insights_rounded,
                accent: const Color(0xFFEC4899),
                subtitle: '${s.upcomingRenewalsCount} due within 14 days',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_subscriptions.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text('No subscriptions tracked yet.'),
              ),
            ),
          )
        else
          ..._subscriptions.map((sub) {
            final color = PulseFormatters.categoryColor(sub.category);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.16),
                          child: Icon(
                            PulseFormatters.categoryIcon(sub.category),
                            color: color,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sub.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                decoration: sub.isActive
                                    ? null
                                    : TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              '${PulseFormatters.money(sub.amountCents, _currency)} / ${sub.billingCycle.name} • Next: ${PulseFormatters.shortDate(sub.nextRenewalDate)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: !sub.isActive
                              ? null
                              : () async {
                                  await client.subscription
                                      .paySubscriptionRenewal(sub.id!);
                                  _toast('Recorded renewal for ${sub.name}');
                                  await _loadAll(silent: true);
                                },
                          icon: const Icon(Icons.check_circle_outline, size: 16),
                          label: const Text('Pay Renewal'),
                        ),
                        const SizedBox(width: 6),
                        Switch(
                          value: sub.isActive,
                          onChanged: (v) async {
                            await client.subscription.toggleSubscription(
                              id: sub.id!,
                              isActive: v,
                            );
                            await _loadAll(silent: true);
                          },
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () async {
                            await client.subscription
                                .deleteSubscription(sub.id!);
                            _toast('Subscription deleted');
                            await _loadAll(silent: true);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildGoalsAndSettingsTab() {
    final prefs = _preferences;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Savings Goals',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () async {
                await showGoalDialog(
                  context,
                  currency: _currency,
                  onSave: ({
                    required name,
                    required targetCents,
                    required initialSavedCents,
                    deadline,
                    required colorHex,
                    required iconKey,
                  }) async {
                    await client.goal.createGoal(
                      name: name,
                      targetCents: targetCents,
                      initialSavedCents: initialSavedCents,
                      deadline: deadline,
                      colorHex: colorHex,
                      iconKey: iconKey,
                    );
                    _toast('Savings goal created');
                    await _loadAll(silent: true);
                  },
                );
              },
              icon: const Icon(Icons.add_rounded),
              label: const Text('New Goal'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_goals.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(28),
              child: Center(child: Text('No savings goals yet.')),
            ),
          )
        else
          ..._goals.map((g) {
            final color = PulseFormatters.parseHex(g.colorHex);
            final pct = g.targetCents == 0
                ? 0.0
                : (g.savedCents / g.targetCents).clamp(0.0, 1.0);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.16),
                          child: Icon(
                            PulseFormatters.goalIcon(g.iconKey),
                            color: color,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                g.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              if (g.deadline != null)
                                Text(
                                  'Target date: ${PulseFormatters.shortDate(g.deadline!)}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () async {
                            await showContributeDialog(
                              context,
                              goal: g,
                              currency: _currency,
                              onContribute: (amountCents, note) async {
                                await client.goal.contributeToGoal(
                                  id: g.id!,
                                  amountCents: amountCents,
                                  note: note,
                                );
                                _toast('Contribution recorded!');
                                await _loadAll(silent: true);
                              },
                            );
                          },
                          icon: const Icon(Icons.add_rounded, size: 16),
                          label: const Text('Contribute'),
                        ),
                        IconButton(
                          tooltip: 'Delete goal',
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () async {
                            await client.goal.deleteGoal(g.id!);
                            _toast('Goal deleted');
                            await _loadAll(silent: true);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: pct,
                      color: color,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${PulseFormatters.money(g.savedCents, _currency)} saved',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${(pct * 100).toStringAsFixed(0)}% of ${PulseFormatters.money(g.targetCents, _currency)}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        const SizedBox(height: 24),
        if (prefs != null) _buildSettingsCard(prefs),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSettingsCard(UserPreference prefs) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Workspace Settings & Account',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 180,
                  child: DropdownButtonFormField<CurrencyCode>(
                    initialValue: prefs.currency,
                    decoration: const InputDecoration(labelText: 'Currency'),
                    items: CurrencyCode.values
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text(
                              '${c.name.toUpperCase()} (${PulseFormatters.currencySymbol(c)})',
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (v) async {
                      if (v == null) return;
                      await client.dashboard.updatePreferences(
                        displayName: prefs.displayName,
                        currency: v,
                        monthlyIncomeTargetCents: prefs.monthlyIncomeTargetCents,
                        darkModeEnabled: prefs.darkModeEnabled,
                      );
                      await _loadAll(silent: true);
                    },
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Dark mode'),
                    const SizedBox(width: 8),
                    Switch(
                      value: prefs.darkModeEnabled,
                      onChanged: (v) async {
                        widget.onThemeChanged(v);
                        await client.dashboard.updatePreferences(
                          displayName: prefs.displayName,
                          currency: prefs.currency,
                          monthlyIncomeTargetCents:
                              prefs.monthlyIncomeTargetCents,
                          darkModeEnabled: v,
                        );
                        await _loadAll(silent: true);
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                OutlinedButton.icon(
                  onPressed: () async {
                    await client.dashboard.seedSampleData();
                    _toast('Demo data added');
                    await _loadAll(forceRefresh: true);
                  },
                  icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                  label: const Text('Seed Demo Data'),
                ),
                OutlinedButton.icon(
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Clear all your records?'),
                        content: const Text(
                          'This permanently deletes all transactions, budgets, subscriptions, and goals for your account.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Clear Data'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await client.dashboard.clearAllUserData();
                      _toast('All records cleared');
                      await _loadAll(forceRefresh: true);
                    }
                  },
                  icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                  label: const Text('Clear All Data'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  ),
                  onPressed: () async {
                    await _liveSub?.cancel();
                    await client.auth.signOutDevice();
                  },
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text('Sign Out'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    required this.subtitle,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accent;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: accent),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
