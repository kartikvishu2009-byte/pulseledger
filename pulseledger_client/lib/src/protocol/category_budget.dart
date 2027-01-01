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
import 'transaction_category.dart' as _ih05epmw;

/// Monthly spending limit per category for an authenticated user.
abstract class CategoryBudget
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryBudget._({
    this.id,
    required this.ownerId,
    required this.category,
    required this.monthKey,
    required this.limitCents,
    required this.alertThresholdPercent,
    required this.updatedAt,
  });

  factory CategoryBudget({
    int? id,
    required _isc.UuidValue ownerId,
    required _ih05epmw.TransactionCategory category,
    required String monthKey,
    required int limitCents,
    required int alertThresholdPercent,
    required DateTime updatedAt,
  }) = _CategoryBudgetImpl;

  factory CategoryBudget.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryBudget(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      category: _ih05epmw.TransactionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      monthKey: jsonSerialization['monthKey'] as String,
      limitCents: jsonSerialization['limitCents'] as int,
      alertThresholdPercent: jsonSerialization['alertThresholdPercent'] as int,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  _ih05epmw.TransactionCategory category;

  String monthKey;

  int limitCents;

  int alertThresholdPercent;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CategoryBudget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryBudget copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    _ih05epmw.TransactionCategory? category,
    String? monthKey,
    int? limitCents,
    int? alertThresholdPercent,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryBudget',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'category': category.toJson(),
      'monthKey': monthKey,
      'limitCents': limitCents,
      'alertThresholdPercent': alertThresholdPercent,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryBudget',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'category': category.toJson(),
      'monthKey': monthKey,
      'limitCents': limitCents,
      'alertThresholdPercent': alertThresholdPercent,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategoryBudgetImpl extends CategoryBudget {
  _CategoryBudgetImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required _ih05epmw.TransactionCategory category,
    required String monthKey,
    required int limitCents,
    required int alertThresholdPercent,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         category: category,
         monthKey: monthKey,
         limitCents: limitCents,
         alertThresholdPercent: alertThresholdPercent,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CategoryBudget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryBudget copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    _ih05epmw.TransactionCategory? category,
    String? monthKey,
    int? limitCents,
    int? alertThresholdPercent,
    DateTime? updatedAt,
  }) {
    return CategoryBudget(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      category: category ?? this.category,
      monthKey: monthKey ?? this.monthKey,
      limitCents: limitCents ?? this.limitCents,
      alertThresholdPercent:
          alertThresholdPercent ?? this.alertThresholdPercent,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
