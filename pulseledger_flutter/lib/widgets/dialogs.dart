// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:pulseledger_client/pulseledger_client.dart';

import '../utils/formatters.dart';

Future<bool> showTransactionDialog(
  BuildContext context, {
  required CurrencyCode currency,
  required Future<void> Function({
    required String title,
    required int amountCents,
    required TransactionType type,
    required TransactionCategory category,
    required DateTime occurredAt,
    required String accountName,
    String? note,
    required bool isRecurring,
  }) onSave,
  LedgerTransaction? existing,
}) async {
  final formKey = GlobalKey<FormState>();
  final titleCtrl = TextEditingController(text: existing?.title ?? '');
  final amountCtrl = TextEditingController(
    text: existing != null
        ? (existing.amountCents / 100.0).toStringAsFixed(2)
        : '',
  );
  final accountCtrl = TextEditingController(
    text: existing?.accountName ?? 'Main Account',
  );
  final noteCtrl = TextEditingController(text: existing?.note ?? '');

  var type = existing?.type ?? TransactionType.expense;
  var category = existing?.category ?? TransactionCategory.food;
  var occurredAt = existing?.occurredAt.toLocal() ?? DateTime.now();
  var isRecurring = existing?.isRecurring ?? false;
  var saving = false;

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(existing == null ? 'Add Transaction' : 'Edit Transaction'),
        content: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SegmentedButton<TransactionType>(
                    segments: const [
                      ButtonSegment(
                        value: TransactionType.expense,
                        label: Text('Expense'),
                        icon: Icon(Icons.arrow_upward_rounded),
                      ),
                      ButtonSegment(
                        value: TransactionType.income,
                        label: Text('Income'),
                        icon: Icon(Icons.arrow_downward_rounded),
                      ),
                    ],
                    selected: {type},
                    onSelectionChanged: (selection) {
                      setState(() {
                        type = selection.first;
                        if (type == TransactionType.income &&
                            category == TransactionCategory.food) {
                          category = TransactionCategory.salary;
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'e.g. Grocery run or Monthly salary',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: amountCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Amount (${PulseFormatters.currencySymbol(currency)})',
                      hintText: '0.00',
                    ),
                    validator: (v) {
                      final parsed = double.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Enter a valid amount > 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<TransactionCategory>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: TransactionCategory.values
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Row(
                              children: [
                                Icon(
                                  PulseFormatters.categoryIcon(c),
                                  size: 18,
                                  color: PulseFormatters.categoryColor(c),
                                ),
                                const SizedBox(width: 8),
                                Text(PulseFormatters.categoryLabel(c)),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: accountCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Account',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: occurredAt,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) {
                            setState(() => occurredAt = picked);
                          }
                        },
                        icon: const Icon(Icons.calendar_today_rounded, size: 16),
                        label: Text(PulseFormatters.shortDate(occurredAt)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: noteCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Note (optional)',
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Recurring transaction'),
                    value: isRecurring,
                    onChanged: (v) => setState(() => isRecurring = v),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) return;
                    setState(() => saving = true);
                    final cents =
                        (double.parse(amountCtrl.text.trim()) * 100).round();
                    try {
                      await onSave(
                        title: titleCtrl.text.trim(),
                        amountCents: cents,
                        type: type,
                        category: category,
                        occurredAt: occurredAt,
                        accountName: accountCtrl.text.trim().isEmpty
                            ? 'Main Account'
                            : accountCtrl.text.trim(),
                        note: noteCtrl.text.trim(),
                        isRecurring: isRecurring,
                      );
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } catch (e) {
                      setState(() => saving = false);
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text('Could not save: $e')),
                        );
                      }
                    }
                  },
            child: saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(existing == null ? 'Add Entry' : 'Save Changes'),
          ),
        ],
      ),
    ),
  );
  return result == true;
}

Future<bool> showBudgetDialog(
  BuildContext context, {
  required CurrencyCode currency,
  required String monthKey,
  required Future<void> Function({
    required TransactionCategory category,
    required int limitCents,
    required int alertThresholdPercent,
  }) onSave,
  BudgetStatus? existing,
}) async {
  final formKey = GlobalKey<FormState>();
  final limitCtrl = TextEditingController(
    text: existing != null
        ? (existing.budget.limitCents / 100.0).toStringAsFixed(2)
        : '',
  );
  var category = existing?.budget.category ?? TransactionCategory.food;
  var threshold = existing?.budget.alertThresholdPercent.toDouble() ?? 80.0;
  var saving = false;

  final expenseCategories = TransactionCategory.values
      .where(
        (c) =>
            c != TransactionCategory.salary &&
            c != TransactionCategory.freelance &&
            c != TransactionCategory.investments,
      )
      .toList();

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(
          existing == null
              ? 'Set Budget (${PulseFormatters.monthLabel(monthKey)})'
              : 'Edit Budget',
        ),
        content: SizedBox(
          width: 400,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<TransactionCategory>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: expenseCategories
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(PulseFormatters.categoryLabel(c)),
                        ),
                      )
                      .toList(),
                  onChanged: existing != null
                      ? null
                      : (v) {
                          if (v != null) setState(() => category = v);
                        },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: limitCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText:
                        'Monthly Limit (${PulseFormatters.currencySymbol(currency)})',
                  ),
                  validator: (v) {
                    final parsed = double.tryParse((v ?? '').trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a valid limit > 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Alert threshold: ${threshold.round()}%',
                  style: Theme.of(ctx).textTheme.labelLarge,
                ),
                Slider(
                  value: threshold,
                  min: 50,
                  max: 100,
                  divisions: 10,
                  label: '${threshold.round()}%',
                  onChanged: (v) => setState(() => threshold = v),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) return;
                    setState(() => saving = true);
                    final cents =
                        (double.parse(limitCtrl.text.trim()) * 100).round();
                    try {
                      await onSave(
                        category: category,
                        limitCents: cents,
                        alertThresholdPercent: threshold.round(),
                      );
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } catch (e) {
                      setState(() => saving = false);
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text('Could not save budget: $e')),
                        );
                      }
                    }
                  },
            child: const Text('Save Budget'),
          ),
        ],
      ),
    ),
  );
  return result == true;
}

Future<bool> showSubscriptionDialog(
  BuildContext context, {
  required CurrencyCode currency,
  required Future<void> Function({
    required String name,
    required int amountCents,
    required BillingCycle cycle,
    required TransactionCategory category,
    required DateTime nextRenewalDate,
    String? notes,
  }) onSave,
}) async {
  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final notesCtrl = TextEditingController();
  var cycle = BillingCycle.monthly;
  var category = TransactionCategory.subscriptions;
  var renewalDate = DateTime.now().add(const Duration(days: 7));
  var saving = false;

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: const Text('Add Subscription'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Service Name',
                      hintText: 'e.g. Cloud Hosting, Spotify',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: amountCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText:
                          'Amount (${PulseFormatters.currencySymbol(currency)})',
                    ),
                    validator: (v) {
                      final parsed = double.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Enter a valid amount > 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<BillingCycle>(
                          initialValue: cycle,
                          decoration: const InputDecoration(
                            labelText: 'Billing Cycle',
                          ),
                          items: BillingCycle.values
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(
                                    c.name[0].toUpperCase() + c.name.substring(1),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => cycle = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<TransactionCategory>(
                          initialValue: category,
                          decoration: const InputDecoration(
                            labelText: 'Category',
                          ),
                          items: TransactionCategory.values
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(PulseFormatters.categoryLabel(c)),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => category = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: renewalDate,
                          firstDate: DateTime(2024),
                          lastDate: DateTime(2035),
                        );
                        if (picked != null) {
                          setState(() => renewalDate = picked);
                        }
                      },
                      icon: const Icon(Icons.event_repeat_rounded, size: 16),
                      label: Text(
                        'Next renewal: ${PulseFormatters.shortDate(renewalDate)}',
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) return;
                    setState(() => saving = true);
                    final cents =
                        (double.parse(amountCtrl.text.trim()) * 100).round();
                    try {
                      await onSave(
                        name: nameCtrl.text.trim(),
                        amountCents: cents,
                        cycle: cycle,
                        category: category,
                        nextRenewalDate: renewalDate,
                        notes: notesCtrl.text.trim(),
                      );
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } catch (e) {
                      setState(() => saving = false);
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text('Could not save: $e')),
                        );
                      }
                    }
                  },
            child: const Text('Add Subscription'),
          ),
        ],
      ),
    ),
  );
  return result == true;
}

Future<bool> showGoalDialog(
  BuildContext context, {
  required CurrencyCode currency,
  required Future<void> Function({
    required String name,
    required int targetCents,
    required int initialSavedCents,
    DateTime? deadline,
    required String colorHex,
    required String iconKey,
  }) onSave,
}) async {
  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final targetCtrl = TextEditingController();
  final initialCtrl = TextEditingController(text: '0');
  DateTime? deadline = DateTime.now().add(const Duration(days: 120));
  var colorHex = '#10B981';
  var iconKey = 'savings';
  var saving = false;

  const colors = ['#10B981', '#6366F1', '#F59E0B', '#EC4899', '#0EA5E9'];
  const icons = ['savings', 'flight', 'home', 'laptop', 'school', 'car'];

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: const Text('Create Savings Goal'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Goal Name',
                      hintText: 'e.g. Emergency Fund',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: targetCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText:
                                'Target (${PulseFormatters.currencySymbol(currency)})',
                          ),
                          validator: (v) {
                            final parsed = double.tryParse((v ?? '').trim());
                            if (parsed == null || parsed <= 0) return 'Invalid';
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: initialCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText:
                                'Saved (${PulseFormatters.currencySymbol(currency)})',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Icon', style: Theme.of(ctx).textTheme.labelLarge),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: icons.map((key) {
                      final selected = iconKey == key;
                      return ChoiceChip(
                        label: Icon(PulseFormatters.goalIcon(key), size: 18),
                        selected: selected,
                        onSelected: (_) => setState(() => iconKey = key),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  Text('Accent', style: Theme.of(ctx).textTheme.labelLarge),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 10,
                    children: colors.map((hex) {
                      final selected = colorHex == hex;
                      return GestureDetector(
                        onTap: () => setState(() => colorHex = hex),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: PulseFormatters.parseHex(hex),
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(
                                    color: Theme.of(ctx).colorScheme.onSurface,
                                    width: 2.5,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: deadline ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2040),
                      );
                      if (picked != null) setState(() => deadline = picked);
                    },
                    icon: const Icon(Icons.flag_rounded, size: 16),
                    label: Text(
                      deadline == null
                          ? 'Set target date'
                          : 'Target: ${PulseFormatters.shortDate(deadline!)}',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) return;
                    setState(() => saving = true);
                    final target =
                        (double.parse(targetCtrl.text.trim()) * 100).round();
                    final initial =
                        ((double.tryParse(initialCtrl.text.trim()) ?? 0) * 100)
                            .round();
                    try {
                      await onSave(
                        name: nameCtrl.text.trim(),
                        targetCents: target,
                        initialSavedCents: initial < 0 ? 0 : initial,
                        deadline: deadline,
                        colorHex: colorHex,
                        iconKey: iconKey,
                      );
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } catch (e) {
                      setState(() => saving = false);
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text('Could not save goal: $e')),
                        );
                      }
                    }
                  },
            child: const Text('Create Goal'),
          ),
        ],
      ),
    ),
  );
  return result == true;
}

Future<bool> showContributeDialog(
  BuildContext context, {
  required SavingsGoal goal,
  required CurrencyCode currency,
  required Future<void> Function(int amountCents, String? note) onContribute,
}) async {
  final formKey = GlobalKey<FormState>();
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();
  var saving = false;

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text('Contribute to ${goal.name}'),
        content: SizedBox(
          width: 360,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText:
                        'Amount (${PulseFormatters.currencySymbol(currency)})',
                    helperText: 'Also logged as a savings transaction.',
                  ),
                  validator: (v) {
                    final parsed = double.tryParse((v ?? '').trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter an amount > 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(labelText: 'Note (optional)'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) return;
                    setState(() => saving = true);
                    final cents =
                        (double.parse(amountCtrl.text.trim()) * 100).round();
                    try {
                      await onContribute(cents, noteCtrl.text.trim());
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } catch (e) {
                      setState(() => saving = false);
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text('Failed: $e')),
                        );
                      }
                    }
                  },
            child: const Text('Add Funds'),
          ),
        ],
      ),
    ),
  );
  return result == true;
}
