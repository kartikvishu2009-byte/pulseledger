// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:pulseledger_client/pulseledger_client.dart';

class PulseFormatters {
  static String currencySymbol(CurrencyCode code) {
    switch (code) {
      case CurrencyCode.usd:
        return r'$';
      case CurrencyCode.inr:
        return '₹';
      case CurrencyCode.eur:
        return '€';
      case CurrencyCode.gbp:
        return '£';
    }
  }

  static String money(int cents, CurrencyCode code, {bool signed = false}) {
    final isNeg = cents < 0;
    final abs = cents.abs() / 100.0;
    final parts = abs.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final buffer = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      final posFromEnd = intPart.length - i;
      buffer.write(intPart[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }
    final prefix = isNeg
        ? '-'
        : (signed && cents > 0 ? '+' : '');
    return '$prefix${currencySymbol(code)}$buffer.${parts[1]}';
  }

  static String compactMoney(int cents, CurrencyCode code) {
    final abs = cents.abs() / 100.0;
    final sign = cents < 0 ? '-' : '';
    final sym = currencySymbol(code);
    if (abs >= 1000000) return '$sign$sym${(abs / 1000000).toStringAsFixed(1)}M';
    if (abs >= 1000) return '$sign$sym${(abs / 1000).toStringAsFixed(1)}k';
    return '$sign$sym${abs.toStringAsFixed(0)}';
  }

  static String monthKeyFromDate(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    return '${dt.year}-$m';
  }

  static String monthLabel(String monthKey) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final parts = monthKey.split('-');
    if (parts.length != 2) return monthKey;
    final y = parts[0];
    final m = int.tryParse(parts[1]) ?? 1;
    return '${names[(m - 1).clamp(0, 11)]} $y';
  }

  static String shortMonth(String monthKey) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final parts = monthKey.split('-');
    if (parts.length != 2) return monthKey;
    final m = int.tryParse(parts[1]) ?? 1;
    return names[(m - 1).clamp(0, 11)];
  }

  static String shiftMonthKey(String monthKey, int deltaMonths) {
    final parts = monthKey.split('-');
    var year = int.parse(parts[0]);
    var month = int.parse(parts[1]) + deltaMonths;
    while (month <= 0) {
      month += 12;
      year -= 1;
    }
    while (month > 12) {
      month -= 12;
      year += 1;
    }
    return '$year-${month.toString().padLeft(2, '0')}';
  }

  static String shortDate(DateTime dt) {
    final local = dt.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[local.month - 1]} ${local.day}, ${local.year}';
  }

  static String categoryLabel(TransactionCategory cat) {
    switch (cat) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.freelance:
        return 'Freelance';
      case TransactionCategory.investments:
        return 'Investments';
      case TransactionCategory.housing:
        return 'Housing';
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.transport:
        return 'Transport';
      case TransactionCategory.utilities:
        return 'Utilities';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.health:
        return 'Health';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.subscriptions:
        return 'Subscriptions';
      case TransactionCategory.savings:
        return 'Savings';
      case TransactionCategory.other:
        return 'Other';
    }
  }

  static IconData categoryIcon(TransactionCategory cat) {
    switch (cat) {
      case TransactionCategory.salary:
        return Icons.payments_rounded;
      case TransactionCategory.freelance:
        return Icons.work_outline_rounded;
      case TransactionCategory.investments:
        return Icons.trending_up_rounded;
      case TransactionCategory.housing:
        return Icons.home_rounded;
      case TransactionCategory.food:
        return Icons.restaurant_rounded;
      case TransactionCategory.transport:
        return Icons.directions_car_rounded;
      case TransactionCategory.utilities:
        return Icons.bolt_rounded;
      case TransactionCategory.entertainment:
        return Icons.movie_outlined;
      case TransactionCategory.health:
        return Icons.favorite_outline_rounded;
      case TransactionCategory.shopping:
        return Icons.shopping_bag_outlined;
      case TransactionCategory.subscriptions:
        return Icons.autorenew_rounded;
      case TransactionCategory.savings:
        return Icons.savings_rounded;
      case TransactionCategory.other:
        return Icons.category_outlined;
    }
  }

  static Color categoryColor(TransactionCategory cat) {
    switch (cat) {
      case TransactionCategory.salary:
        return const Color(0xFF10B981);
      case TransactionCategory.freelance:
        return const Color(0xFF06B6D4);
      case TransactionCategory.investments:
        return const Color(0xFF0EA5E9);
      case TransactionCategory.housing:
        return const Color(0xFF6366F1);
      case TransactionCategory.food:
        return const Color(0xFFF59E0B);
      case TransactionCategory.transport:
        return const Color(0xFF8B5CF6);
      case TransactionCategory.utilities:
        return const Color(0xFF14B8A6);
      case TransactionCategory.entertainment:
        return const Color(0xFFEC4899);
      case TransactionCategory.health:
        return const Color(0xFFEF4444);
      case TransactionCategory.shopping:
        return const Color(0xFFF97316);
      case TransactionCategory.subscriptions:
        return const Color(0xFF3B82F6);
      case TransactionCategory.savings:
        return const Color(0xFF22C55E);
      case TransactionCategory.other:
        return const Color(0xFF64748B);
    }
  }

  static IconData goalIcon(String key) {
    switch (key) {
      case 'flight':
        return Icons.flight_takeoff_rounded;
      case 'home':
        return Icons.home_work_rounded;
      case 'laptop':
        return Icons.laptop_mac_rounded;
      case 'school':
        return Icons.school_rounded;
      case 'car':
        return Icons.directions_car_filled_rounded;
      default:
        return Icons.savings_rounded;
    }
  }

  static Color parseHex(String hex) {
    final cleaned = hex.replaceAll('#', '');
    final value = int.tryParse(
      cleaned.length == 6 ? 'FF$cleaned' : cleaned,
      radix: 16,
    );
    return Color(value ?? 0xFF10B981);
  }
}
