import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:pulseledger_client/pulseledger_client.dart';

import '../utils/formatters.dart';

class CashflowTrendChart extends StatelessWidget {
  const CashflowTrendChart({
    super.key,
    required this.points,
    required this.currency,
  });

  final List<MonthlyCashflowPoint> points;
  final CurrencyCode currency;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    if (points.isEmpty) {
      return const SizedBox(
        height: 190,
        child: Center(child: Text('No cashflow data yet')),
      );
    }

    final maxVal = points.fold<int>(
      1,
      (prev, p) => math.max(prev, math.max(p.incomeCents, p.expenseCents)),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _LegendDot(color: const Color(0xFF10B981), label: 'Income'),
            const SizedBox(width: 16),
            _LegendDot(color: const Color(0xFF6366F1), label: 'Expenses'),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 190,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: points.map((p) {
              final incRatio = (p.incomeCents / maxVal).clamp(0.0, 1.0);
              final expRatio = (p.expenseCents / maxVal).clamp(0.0, 1.0);
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Tooltip(
                              message:
                                  '${PulseFormatters.monthLabel(p.monthKey)} Income: ${PulseFormatters.money(p.incomeCents, currency)}',
                              child: _AnimatedBar(
                                heightFactor: incRatio,
                                color: const Color(0xFF10B981),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Tooltip(
                              message:
                                  '${PulseFormatters.monthLabel(p.monthKey)} Expenses: ${PulseFormatters.money(p.expenseCents, currency)}',
                              child: _AnimatedBar(
                                heightFactor: expRatio,
                                color: const Color(0xFF6366F1),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        PulseFormatters.shortMonth(p.monthKey),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  const _AnimatedBar({required this.heightFactor, required this.color});

  final double heightFactor;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final barHeight = math.max(
          heightFactor > 0 ? 6.0 : 2.0,
          constraints.maxHeight * heightFactor,
        );
        return AnimatedContainer(
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          width: 14,
          height: barHeight,
          decoration: BoxDecoration(
            color: heightFactor > 0 ? color : color.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(6),
          ),
        );
      },
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}

class CategoryDonutChart extends StatelessWidget {
  const CategoryDonutChart({
    super.key,
    required this.items,
    required this.totalExpenseCents,
    required this.currency,
  });

  final List<CategoryBreakdown> items;
  final int totalExpenseCents;
  final CurrencyCode currency;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    if (items.isEmpty || totalExpenseCents <= 0) {
      return const SizedBox(
        height: 180,
        child: Center(child: Text('No expenses recorded for this month')),
      );
    }

    final displayItems = items.take(6).toList();
    return Column(
      children: [
        SizedBox(
          height: 168,
          width: 168,
          child: CustomPaint(
            painter: _DonutPainter(
              items: displayItems,
              totalCents: totalExpenseCents,
              trackColor: cs.surfaceContainerHighest,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Spent',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    PulseFormatters.compactMoney(totalExpenseCents, currency),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Column(
          children: displayItems.map((entry) {
            final color = PulseFormatters.categoryColor(entry.category);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      PulseFormatters.categoryLabel(entry.category),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    '${entry.sharePercent.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    PulseFormatters.money(entry.spentCents, currency),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({
    required this.items,
    required this.totalCents,
    required this.trackColor,
  });

  final List<CategoryBreakdown> items;
  final int totalCents;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 12;
    const strokeWidth = 20.0;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    var startAngle = -math.pi / 2;
    for (final item in items) {
      final sweep = (item.spentCents / totalCents) * math.pi * 2;
      if (sweep <= 0) continue;
      final paint = Paint()
        ..color = PulseFormatters.categoryColor(item.category)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        math.max(0.02, sweep - 0.03),
        false,
        paint,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.items != items || oldDelegate.totalCents != totalCents;
}
