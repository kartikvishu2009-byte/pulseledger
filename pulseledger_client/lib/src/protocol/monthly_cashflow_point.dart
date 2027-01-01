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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Aggregated cashflow totals for a single calendar month (YYYY-MM).
abstract class MonthlyCashflowPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MonthlyCashflowPoint._({
    required this.monthKey,
    required this.incomeCents,
    required this.expenseCents,
    required this.netCents,
  });

  factory MonthlyCashflowPoint({
    required String monthKey,
    required int incomeCents,
    required int expenseCents,
    required int netCents,
  }) = _MonthlyCashflowPointImpl;

  factory MonthlyCashflowPoint.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MonthlyCashflowPoint(
      monthKey: jsonSerialization['monthKey'] as String,
      incomeCents: jsonSerialization['incomeCents'] as int,
      expenseCents: jsonSerialization['expenseCents'] as int,
      netCents: jsonSerialization['netCents'] as int,
    );
  }

  String monthKey;

  int incomeCents;

  int expenseCents;

  int netCents;

  /// Returns a shallow copy of this [MonthlyCashflowPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MonthlyCashflowPoint copyWith({
    String? monthKey,
    int? incomeCents,
    int? expenseCents,
    int? netCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MonthlyCashflowPoint',
      'monthKey': monthKey,
      'incomeCents': incomeCents,
      'expenseCents': expenseCents,
      'netCents': netCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MonthlyCashflowPoint',
      'monthKey': monthKey,
      'incomeCents': incomeCents,
      'expenseCents': expenseCents,
      'netCents': netCents,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MonthlyCashflowPointImpl extends MonthlyCashflowPoint {
  _MonthlyCashflowPointImpl({
    required String monthKey,
    required int incomeCents,
    required int expenseCents,
    required int netCents,
  }) : super._(
         monthKey: monthKey,
         incomeCents: incomeCents,
         expenseCents: expenseCents,
         netCents: netCents,
       );

  /// Returns a shallow copy of this [MonthlyCashflowPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MonthlyCashflowPoint copyWith({
    String? monthKey,
    int? incomeCents,
    int? expenseCents,
    int? netCents,
  }) {
    return MonthlyCashflowPoint(
      monthKey: monthKey ?? this.monthKey,
      incomeCents: incomeCents ?? this.incomeCents,
      expenseCents: expenseCents ?? this.expenseCents,
      netCents: netCents ?? this.netCents,
    );
  }
}
