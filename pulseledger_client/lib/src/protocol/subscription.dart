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
import 'billing_cycle.dart' as _iwa3e1ih;
import 'transaction_category.dart' as _ih05epmw;

/// Recurring bill or digital subscription tracked by a user.
abstract class Subscription
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Subscription._({
    this.id,
    required this.ownerId,
    required this.name,
    required this.amountCents,
    required this.billingCycle,
    required this.category,
    required this.nextRenewalDate,
    required this.isActive,
    this.notes,
    required this.createdAt,
  });

  factory Subscription({
    int? id,
    required _isc.UuidValue ownerId,
    required String name,
    required int amountCents,
    required _iwa3e1ih.BillingCycle billingCycle,
    required _ih05epmw.TransactionCategory category,
    required DateTime nextRenewalDate,
    required bool isActive,
    String? notes,
    required DateTime createdAt,
  }) = _SubscriptionImpl;

  factory Subscription.fromJson(Map<String, dynamic> jsonSerialization) {
    return Subscription(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      name: jsonSerialization['name'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
      billingCycle: _iwa3e1ih.BillingCycle.fromJson(
        (jsonSerialization['billingCycle'] as String),
      ),
      category: _ih05epmw.TransactionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      nextRenewalDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextRenewalDate'],
      ),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      notes: jsonSerialization['notes'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  String name;

  int amountCents;

  _iwa3e1ih.BillingCycle billingCycle;

  _ih05epmw.TransactionCategory category;

  DateTime nextRenewalDate;

  bool isActive;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Subscription copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? name,
    int? amountCents,
    _iwa3e1ih.BillingCycle? billingCycle,
    _ih05epmw.TransactionCategory? category,
    DateTime? nextRenewalDate,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'name': name,
      'amountCents': amountCents,
      'billingCycle': billingCycle.toJson(),
      'category': category.toJson(),
      'nextRenewalDate': nextRenewalDate.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'name': name,
      'amountCents': amountCents,
      'billingCycle': billingCycle.toJson(),
      'category': category.toJson(),
      'nextRenewalDate': nextRenewalDate.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionImpl extends Subscription {
  _SubscriptionImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String name,
    required int amountCents,
    required _iwa3e1ih.BillingCycle billingCycle,
    required _ih05epmw.TransactionCategory category,
    required DateTime nextRenewalDate,
    required bool isActive,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         name: name,
         amountCents: amountCents,
         billingCycle: billingCycle,
         category: category,
         nextRenewalDate: nextRenewalDate,
         isActive: isActive,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Subscription copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? name,
    int? amountCents,
    _iwa3e1ih.BillingCycle? billingCycle,
    _ih05epmw.TransactionCategory? category,
    DateTime? nextRenewalDate,
    bool? isActive,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return Subscription(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      amountCents: amountCents ?? this.amountCents,
      billingCycle: billingCycle ?? this.billingCycle,
      category: category ?? this.category,
      nextRenewalDate: nextRenewalDate ?? this.nextRenewalDate,
      isActive: isActive ?? this.isActive,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
