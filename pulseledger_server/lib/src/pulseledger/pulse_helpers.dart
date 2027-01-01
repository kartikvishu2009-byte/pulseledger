import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared authorization, validation, caching, and streaming utilities for PulseLedger.
class PulseHelpers {
  static const String cacheGroupPrefix = 'pulseledger_summary';
  static const Duration summaryCacheTtl = Duration(seconds: 45);

  /// Extracts the authenticated user's UUID from the session, or throws [PulseException].
  static UuidValue requireOwnerId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw PulseException(
        message: 'Authentication required to access PulseLedger.',
        code: 'UNAUTHENTICATED',
      );
    }
    return authInfo.authUserId;
  }

  /// Validates and normalizes a `YYYY-MM` month key, defaulting to the current UTC month.
  static String normalizeMonthKey(String? rawMonthKey) {
    final now = DateTime.now().toUtc();
    if (rawMonthKey == null || rawMonthKey.trim().isEmpty) {
      return formatMonthKey(now);
    }
    final trimmed = rawMonthKey.trim();
    final regex = RegExp(r'^\d{4}-(0[1-9]|1[0-2])$');
    if (!regex.hasMatch(trimmed)) {
      throw PulseException(
        message: 'Month key must use YYYY-MM format (e.g. 2027-01).',
        code: 'INVALID_MONTH_KEY',
      );
    }
    return trimmed;
  }

  static String formatMonthKey(DateTime dt) {
    final utc = dt.toUtc();
    final month = utc.month.toString().padLeft(2, '0');
    return '${utc.year}-$month';
  }

  /// Inclusive start DateTime (UTC) for a `YYYY-MM` month key.
  static DateTime monthStartUtc(String monthKey) {
    final parts = monthKey.split('-');
    return DateTime.utc(int.parse(parts[0]), int.parse(parts[1]), 1);
  }

  /// Exclusive end DateTime (UTC) for a `YYYY-MM` month key.
  static DateTime monthEndUtc(String monthKey) {
    final start = monthStartUtc(monthKey);
    return start.month == 12
        ? DateTime.utc(start.year + 1, 1, 1)
        : DateTime.utc(start.year, start.month + 1, 1);
  }

  /// Returns the previous `count` month keys ending with [monthKey] (oldest first).
  static List<String> trailingMonthKeys(String monthKey, int count) {
    final endStart = monthStartUtc(monthKey);
    final keys = <String>[];
    for (var offset = count - 1; offset >= 0; offset--) {
      var year = endStart.year;
      var month = endStart.month - offset;
      while (month <= 0) {
        month += 12;
        year -= 1;
      }
      keys.add('$year-${month.toString().padLeft(2, '0')}');
    }
    return keys;
  }

  static String validateNonEmptyText(
    String value,
    String fieldName, {
    int maxLength = 120,
  }) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw PulseException(
        message: '$fieldName cannot be empty.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (trimmed.length > maxLength) {
      throw PulseException(
        message: '$fieldName must be $maxLength characters or fewer.',
        code: 'VALIDATION_ERROR',
      );
    }
    return trimmed;
  }

  static int validatePositiveAmount(int amountCents, String fieldName) {
    if (amountCents <= 0) {
      throw PulseException(
        message: '$fieldName must be greater than zero.',
        code: 'VALIDATION_ERROR',
      );
    }
    return amountCents;
  }

  /// Monthly equivalent cost in cents for a subscription.
  static int monthlyEquivalentCents(int amountCents, BillingCycle cycle) {
    switch (cycle) {
      case BillingCycle.weekly:
        return (amountCents * 52 / 12).round();
      case BillingCycle.monthly:
        return amountCents;
      case BillingCycle.yearly:
        return (amountCents / 12).round();
    }
  }

  /// Advances a renewal date by one billing cycle.
  static DateTime advanceRenewalDate(DateTime current, BillingCycle cycle) {
    final utc = current.toUtc();
    switch (cycle) {
      case BillingCycle.weekly:
        return utc.add(const Duration(days: 7));
      case BillingCycle.monthly:
        final nextMonth = utc.month == 12 ? 1 : utc.month + 1;
        final nextYear = utc.month == 12 ? utc.year + 1 : utc.year;
        final maxDay = DateTime.utc(nextYear, nextMonth + 1, 0).day;
        final day = utc.day > maxDay ? maxDay : utc.day;
        return DateTime.utc(nextYear, nextMonth, day, utc.hour, utc.minute);
      case BillingCycle.yearly:
        final nextYear = utc.year + 1;
        final maxDay = DateTime.utc(nextYear, utc.month + 1, 0).day;
        final day = utc.day > maxDay ? maxDay : utc.day;
        return DateTime.utc(nextYear, utc.month, day, utc.hour, utc.minute);
    }
  }

  static String userChannel(UuidValue ownerId) => 'pulseledger:user:$ownerId';

  static String summaryCacheKey(UuidValue ownerId, String monthKey) =>
      '$cacheGroupPrefix:$ownerId:$monthKey';

  static String summaryGroupKey(UuidValue ownerId) =>
      '$cacheGroupPrefix:group:$ownerId';

  /// Returns whether Redis is configured and enabled on this Serverpod instance.
  static bool isRedisEnabled(Session session) {
    final redis = session.server.serverpod.config.redis;
    return redis?.enabled == true;
  }

  /// Invalidates all cached dashboard summaries for [ownerId].
  static Future<void> invalidateUserSummaryCache(
    Session session,
    UuidValue ownerId,
  ) async {
    try {
      await session.caches.global.invalidateGroup(summaryGroupKey(ownerId));
    } catch (e, st) {
      session.log(
        'Cache invalidation fallback error: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
    }
  }

  /// Broadcasts a real-time update event to the user's personal stream channel.
  static Future<void> emitLiveUpdate(
    Session session,
    UuidValue ownerId, {
    required String eventType,
    int? entityId,
    required String message,
  }) async {
    await invalidateUserSummaryCache(session, ownerId);
    try {
      await session.messages.postMessage(
        userChannel(ownerId),
        LiveUpdateEvent(
          eventType: eventType,
          entityId: entityId,
          message: message,
          timestamp: DateTime.now().toUtc(),
        ),
        scope: MessageScope.auto,
      );
    } catch (e, st) {
      session.log(
        'Live update broadcast failed: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
    }
  }

  /// Formats a field for RFC 4180 CSV output.
  static String csvCell(String? value) {
    if (value == null) return '';
    final escaped = value.replaceAll('"', '""');
    if (escaped.contains(',') ||
        escaped.contains('"') ||
        escaped.contains('\n')) {
      return '"$escaped"';
    }
    return escaped;
  }
}
