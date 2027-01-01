// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulseledger/utils/formatters.dart';
import 'package:pulseledger/widgets/charts.dart';
import 'package:pulseledger_client/pulseledger_client.dart';

void main() {
  group('PulseFormatters', () {
    test('formats currencies accurately with thousands separators', () {
      expect(PulseFormatters.money(123456, CurrencyCode.usd), r'$1,234.56');
      expect(PulseFormatters.money(-50000, CurrencyCode.inr), '-₹500.00');
      expect(
        PulseFormatters.money(4200, CurrencyCode.eur, signed: true),
        '+€42.00',
      );
      expect(PulseFormatters.compactMoney(2500000, CurrencyCode.usd), r'$25.0k');
    });

    test('shifts YYYY-MM month keys across year boundaries', () {
      expect(PulseFormatters.shiftMonthKey('2027-01', -1), '2026-12');
      expect(PulseFormatters.shiftMonthKey('2026-12', 1), '2027-01');
      expect(PulseFormatters.monthLabel('2027-01'), 'Jan 2027');
    });
  });

  group('Charts', () {
    testWidgets('renders CashflowTrendChart labels and legend', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CashflowTrendChart(
              currency: CurrencyCode.usd,
              points: [
                MonthlyCashflowPoint(
                  monthKey: '2026-11',
                  incomeCents: 400000,
                  expenseCents: 250000,
                  netCents: 150000,
                ),
                MonthlyCashflowPoint(
                  monthKey: '2026-12',
                  incomeCents: 450000,
                  expenseCents: 280000,
                  netCents: 170000,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Expenses'), findsOneWidget);
      expect(find.text('Nov'), findsOneWidget);
      expect(find.text('Dec'), findsOneWidget);
    });

    testWidgets('renders CategoryDonutChart legend and total', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CategoryDonutChart(
              currency: CurrencyCode.usd,
              totalExpenseCents: 100000,
              items: [
                CategoryBreakdown(
                  category: TransactionCategory.housing,
                  spentCents: 65000,
                  sharePercent: 65.0,
                ),
                CategoryBreakdown(
                  category: TransactionCategory.food,
                  spentCents: 35000,
                  sharePercent: 35.0,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Housing'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('65.0%'), findsOneWidget);
      expect(find.text('35.0%'), findsOneWidget);
    });
  });
}
