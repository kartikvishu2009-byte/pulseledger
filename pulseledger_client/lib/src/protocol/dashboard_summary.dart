/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:pulseledger_client/src/protocol/protocol.dart' as _ixbi0oor;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'budget_status.dart' as _id81rf4r;
import 'category_breakdown.dart' as _i15vewrf;
import 'monthly_cashflow_point.dart' as _ir4y3dfe;
import 'subscription.dart' as _id87rjmt;

/// Computed monthly financial overview cached in Redis / Serverpod cache.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.monthKey,
    required this.totalBalanceCents,
    required this.monthlyIncomeCents,
    required this.monthlyExpenseCents,
    required this.netCashflowCents,
    required this.savingsRatePercent,
    required this.monthlySubscriptionBurnCents,
    required this.annualSubscriptionBurnCents,
    required this.upcomingRenewalsCount,
    required this.upcomingRenewals,
    required this.budgetAlerts,
    required this.categoryBreakdown,
    required this.sixMonthTrend,
    required this.totalGoalSavedCents,
    required this.totalGoalTargetCents,
    required this.cacheHit,
    required this.cacheSource,
    required this.generatedAt,
  });

  factory DashboardSummary({
    required String monthKey,
    required int totalBalanceCents,
    required int monthlyIncomeCents,
    required int monthlyExpenseCents,
    required int netCashflowCents,
    required double savingsRatePercent,
    required int monthlySubscriptionBurnCents,
    required int annualSubscriptionBurnCents,
    required int upcomingRenewalsCount,
    required List<_id87rjmt.Subscription> upcomingRenewals,
    required List<_id81rf4r.BudgetStatus> budgetAlerts,
    required List<_i15vewrf.CategoryBreakdown> categoryBreakdown,
    required List<_ir4y3dfe.MonthlyCashflowPoint> sixMonthTrend,
    required int totalGoalSavedCents,
    required int totalGoalTargetCents,
    required bool cacheHit,
    required String cacheSource,
    required DateTime generatedAt,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      monthKey: jsonSerialization['monthKey'] as String,
      totalBalanceCents: jsonSerialization['totalBalanceCents'] as int,
      monthlyIncomeCents: jsonSerialization['monthlyIncomeCents'] as int,
      monthlyExpenseCents: jsonSerialization['monthlyExpenseCents'] as int,
      netCashflowCents: jsonSerialization['netCashflowCents'] as int,
      savingsRatePercent: (jsonSerialization['savingsRatePercent'] as num)
          .toDouble(),
      monthlySubscriptionBurnCents:
          jsonSerialization['monthlySubscriptionBurnCents'] as int,
      annualSubscriptionBurnCents:
          jsonSerialization['annualSubscriptionBurnCents'] as int,
      upcomingRenewalsCount: jsonSerialization['upcomingRenewalsCount'] as int,
      upcomingRenewals: _ixbi0oor.Protocol()
          .deserialize<List<_id87rjmt.Subscription>>(
            jsonSerialization['upcomingRenewals'],
          ),
      budgetAlerts: _ixbi0oor.Protocol()
          .deserialize<List<_id81rf4r.BudgetStatus>>(
            jsonSerialization['budgetAlerts'],
          ),
      categoryBreakdown: _ixbi0oor.Protocol()
          .deserialize<List<_i15vewrf.CategoryBreakdown>>(
            jsonSerialization['categoryBreakdown'],
          ),
      sixMonthTrend: _ixbi0oor.Protocol()
          .deserialize<List<_ir4y3dfe.MonthlyCashflowPoint>>(
            jsonSerialization['sixMonthTrend'],
          ),
      totalGoalSavedCents: jsonSerialization['totalGoalSavedCents'] as int,
      totalGoalTargetCents: jsonSerialization['totalGoalTargetCents'] as int,
      cacheHit: _isc.BoolJsonExtension.fromJson(jsonSerialization['cacheHit']),
      cacheSource: jsonSerialization['cacheSource'] as String,
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  String monthKey;

  int totalBalanceCents;

  int monthlyIncomeCents;

  int monthlyExpenseCents;

  int netCashflowCents;

  double savingsRatePercent;

  int monthlySubscriptionBurnCents;

  int annualSubscriptionBurnCents;

  int upcomingRenewalsCount;

  List<_id87rjmt.Subscription> upcomingRenewals;

  List<_id81rf4r.BudgetStatus> budgetAlerts;

  List<_i15vewrf.CategoryBreakdown> categoryBreakdown;

  List<_ir4y3dfe.MonthlyCashflowPoint> sixMonthTrend;

  int totalGoalSavedCents;

  int totalGoalTargetCents;

  bool cacheHit;

  String cacheSource;

  DateTime generatedAt;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    String? monthKey,
    int? totalBalanceCents,
    int? monthlyIncomeCents,
    int? monthlyExpenseCents,
    int? netCashflowCents,
    double? savingsRatePercent,
    int? monthlySubscriptionBurnCents,
    int? annualSubscriptionBurnCents,
    int? upcomingRenewalsCount,
    List<_id87rjmt.Subscription>? upcomingRenewals,
    List<_id81rf4r.BudgetStatus>? budgetAlerts,
    List<_i15vewrf.CategoryBreakdown>? categoryBreakdown,
    List<_ir4y3dfe.MonthlyCashflowPoint>? sixMonthTrend,
    int? totalGoalSavedCents,
    int? totalGoalTargetCents,
    bool? cacheHit,
    String? cacheSource,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'monthKey': monthKey,
      'totalBalanceCents': totalBalanceCents,
      'monthlyIncomeCents': monthlyIncomeCents,
      'monthlyExpenseCents': monthlyExpenseCents,
      'netCashflowCents': netCashflowCents,
      'savingsRatePercent': savingsRatePercent,
      'monthlySubscriptionBurnCents': monthlySubscriptionBurnCents,
      'annualSubscriptionBurnCents': annualSubscriptionBurnCents,
      'upcomingRenewalsCount': upcomingRenewalsCount,
      'upcomingRenewals': upcomingRenewals.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'budgetAlerts': budgetAlerts.toJson(valueToJson: (v) => v.toJson()),
      'categoryBreakdown': categoryBreakdown.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'sixMonthTrend': sixMonthTrend.toJson(valueToJson: (v) => v.toJson()),
      'totalGoalSavedCents': totalGoalSavedCents,
      'totalGoalTargetCents': totalGoalTargetCents,
      'cacheHit': cacheHit,
      'cacheSource': cacheSource,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'monthKey': monthKey,
      'totalBalanceCents': totalBalanceCents,
      'monthlyIncomeCents': monthlyIncomeCents,
      'monthlyExpenseCents': monthlyExpenseCents,
      'netCashflowCents': netCashflowCents,
      'savingsRatePercent': savingsRatePercent,
      'monthlySubscriptionBurnCents': monthlySubscriptionBurnCents,
      'annualSubscriptionBurnCents': annualSubscriptionBurnCents,
      'upcomingRenewalsCount': upcomingRenewalsCount,
      'upcomingRenewals': upcomingRenewals.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'budgetAlerts': budgetAlerts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'categoryBreakdown': categoryBreakdown.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'sixMonthTrend': sixMonthTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'totalGoalSavedCents': totalGoalSavedCents,
      'totalGoalTargetCents': totalGoalTargetCents,
      'cacheHit': cacheHit,
      'cacheSource': cacheSource,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required String monthKey,
    required int totalBalanceCents,
    required int monthlyIncomeCents,
    required int monthlyExpenseCents,
    required int netCashflowCents,
    required double savingsRatePercent,
    required int monthlySubscriptionBurnCents,
    required int annualSubscriptionBurnCents,
    required int upcomingRenewalsCount,
    required List<_id87rjmt.Subscription> upcomingRenewals,
    required List<_id81rf4r.BudgetStatus> budgetAlerts,
    required List<_i15vewrf.CategoryBreakdown> categoryBreakdown,
    required List<_ir4y3dfe.MonthlyCashflowPoint> sixMonthTrend,
    required int totalGoalSavedCents,
    required int totalGoalTargetCents,
    required bool cacheHit,
    required String cacheSource,
    required DateTime generatedAt,
  }) : super._(
         monthKey: monthKey,
         totalBalanceCents: totalBalanceCents,
         monthlyIncomeCents: monthlyIncomeCents,
         monthlyExpenseCents: monthlyExpenseCents,
         netCashflowCents: netCashflowCents,
         savingsRatePercent: savingsRatePercent,
         monthlySubscriptionBurnCents: monthlySubscriptionBurnCents,
         annualSubscriptionBurnCents: annualSubscriptionBurnCents,
         upcomingRenewalsCount: upcomingRenewalsCount,
         upcomingRenewals: upcomingRenewals,
         budgetAlerts: budgetAlerts,
         categoryBreakdown: categoryBreakdown,
         sixMonthTrend: sixMonthTrend,
         totalGoalSavedCents: totalGoalSavedCents,
         totalGoalTargetCents: totalGoalTargetCents,
         cacheHit: cacheHit,
         cacheSource: cacheSource,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    String? monthKey,
    int? totalBalanceCents,
    int? monthlyIncomeCents,
    int? monthlyExpenseCents,
    int? netCashflowCents,
    double? savingsRatePercent,
    int? monthlySubscriptionBurnCents,
    int? annualSubscriptionBurnCents,
    int? upcomingRenewalsCount,
    List<_id87rjmt.Subscription>? upcomingRenewals,
    List<_id81rf4r.BudgetStatus>? budgetAlerts,
    List<_i15vewrf.CategoryBreakdown>? categoryBreakdown,
    List<_ir4y3dfe.MonthlyCashflowPoint>? sixMonthTrend,
    int? totalGoalSavedCents,
    int? totalGoalTargetCents,
    bool? cacheHit,
    String? cacheSource,
    DateTime? generatedAt,
  }) {
    return DashboardSummary(
      monthKey: monthKey ?? this.monthKey,
      totalBalanceCents: totalBalanceCents ?? this.totalBalanceCents,
      monthlyIncomeCents: monthlyIncomeCents ?? this.monthlyIncomeCents,
      monthlyExpenseCents: monthlyExpenseCents ?? this.monthlyExpenseCents,
      netCashflowCents: netCashflowCents ?? this.netCashflowCents,
      savingsRatePercent: savingsRatePercent ?? this.savingsRatePercent,
      monthlySubscriptionBurnCents:
          monthlySubscriptionBurnCents ?? this.monthlySubscriptionBurnCents,
      annualSubscriptionBurnCents:
          annualSubscriptionBurnCents ?? this.annualSubscriptionBurnCents,
      upcomingRenewalsCount:
          upcomingRenewalsCount ?? this.upcomingRenewalsCount,
      upcomingRenewals:
          upcomingRenewals ??
          this.upcomingRenewals.map((e0) => e0.copyWith()).toList(),
      budgetAlerts:
          budgetAlerts ?? this.budgetAlerts.map((e0) => e0.copyWith()).toList(),
      categoryBreakdown:
          categoryBreakdown ??
          this.categoryBreakdown.map((e0) => e0.copyWith()).toList(),
      sixMonthTrend:
          sixMonthTrend ??
          this.sixMonthTrend.map((e0) => e0.copyWith()).toList(),
      totalGoalSavedCents: totalGoalSavedCents ?? this.totalGoalSavedCents,
      totalGoalTargetCents: totalGoalTargetCents ?? this.totalGoalTargetCents,
      cacheHit: cacheHit ?? this.cacheHit,
      cacheSource: cacheSource ?? this.cacheSource,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
