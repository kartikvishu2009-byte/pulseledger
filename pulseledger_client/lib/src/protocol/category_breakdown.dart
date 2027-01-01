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

/// Spending share for a single category.
abstract class CategoryBreakdown
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryBreakdown._({
    required this.category,
    required this.spentCents,
    required this.sharePercent,
  });

  factory CategoryBreakdown({
    required _ih05epmw.TransactionCategory category,
    required int spentCents,
    required double sharePercent,
  }) = _CategoryBreakdownImpl;

  factory CategoryBreakdown.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryBreakdown(
      category: _ih05epmw.TransactionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      spentCents: jsonSerialization['spentCents'] as int,
      sharePercent: (jsonSerialization['sharePercent'] as num).toDouble(),
    );
  }

  _ih05epmw.TransactionCategory category;

  int spentCents;

  double sharePercent;

  /// Returns a shallow copy of this [CategoryBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryBreakdown copyWith({
    _ih05epmw.TransactionCategory? category,
    int? spentCents,
    double? sharePercent,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryBreakdown',
      'category': category.toJson(),
      'spentCents': spentCents,
      'sharePercent': sharePercent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryBreakdown',
      'category': category.toJson(),
      'spentCents': spentCents,
      'sharePercent': sharePercent,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryBreakdownImpl extends CategoryBreakdown {
  _CategoryBreakdownImpl({
    required _ih05epmw.TransactionCategory category,
    required int spentCents,
    required double sharePercent,
  }) : super._(
         category: category,
         spentCents: spentCents,
         sharePercent: sharePercent,
       );

  /// Returns a shallow copy of this [CategoryBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryBreakdown copyWith({
    _ih05epmw.TransactionCategory? category,
    int? spentCents,
    double? sharePercent,
  }) {
    return CategoryBreakdown(
      category: category ?? this.category,
      spentCents: spentCents ?? this.spentCents,
      sharePercent: sharePercent ?? this.sharePercent,
    );
  }
}
