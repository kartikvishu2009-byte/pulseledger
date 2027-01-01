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
import 'category_budget.dart' as _iurfrxpm;

/// Computed budget utilization status for a category and month.
abstract class BudgetStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BudgetStatus._({
    required this.budget,
    required this.spentCents,
    required this.remainingCents,
    required this.utilizationPercent,
    required this.status,
  });

  factory BudgetStatus({
    required _iurfrxpm.CategoryBudget budget,
    required int spentCents,
    required int remainingCents,
    required double utilizationPercent,
    required String status,
  }) = _BudgetStatusImpl;

  factory BudgetStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return BudgetStatus(
      budget: _ixbi0oor.Protocol().deserialize<_iurfrxpm.CategoryBudget>(
        jsonSerialization['budget'],
      ),
      spentCents: jsonSerialization['spentCents'] as int,
      remainingCents: jsonSerialization['remainingCents'] as int,
      utilizationPercent: (jsonSerialization['utilizationPercent'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
    );
  }

  _iurfrxpm.CategoryBudget budget;

  int spentCents;

  int remainingCents;

  double utilizationPercent;

  String status;

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BudgetStatus copyWith({
    _iurfrxpm.CategoryBudget? budget,
    int? spentCents,
    int? remainingCents,
    double? utilizationPercent,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BudgetStatus',
      'budget': budget.toJson(),
      'spentCents': spentCents,
      'remainingCents': remainingCents,
      'utilizationPercent': utilizationPercent,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BudgetStatus',
      'budget': budget.toJsonForProtocol(),
      'spentCents': spentCents,
      'remainingCents': remainingCents,
      'utilizationPercent': utilizationPercent,
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BudgetStatusImpl extends BudgetStatus {
  _BudgetStatusImpl({
    required _iurfrxpm.CategoryBudget budget,
    required int spentCents,
    required int remainingCents,
    required double utilizationPercent,
    required String status,
  }) : super._(
         budget: budget,
         spentCents: spentCents,
         remainingCents: remainingCents,
         utilizationPercent: utilizationPercent,
         status: status,
       );

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BudgetStatus copyWith({
    _iurfrxpm.CategoryBudget? budget,
    int? spentCents,
    int? remainingCents,
    double? utilizationPercent,
    String? status,
  }) {
    return BudgetStatus(
      budget: budget ?? this.budget.copyWith(),
      spentCents: spentCents ?? this.spentCents,
      remainingCents: remainingCents ?? this.remainingCents,
      utilizationPercent: utilizationPercent ?? this.utilizationPercent,
      status: status ?? this.status,
    );
  }
}
