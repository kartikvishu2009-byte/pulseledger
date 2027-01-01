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
import 'transaction_type.dart' as _ilz5x00w;

/// A user-scoped income or expense transaction stored in PostgreSQL.
abstract class LedgerTransaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerTransaction._({
    this.id,
    required this.ownerId,
    required this.title,
    required this.amountCents,
    required this.type,
    required this.category,
    this.note,
    required this.accountName,
    required this.occurredAt,
    required this.isRecurring,
    this.linkedGoalId,
    this.linkedSubscriptionId,
    required this.createdAt,
  });

  factory LedgerTransaction({
    int? id,
    required _isc.UuidValue ownerId,
    required String title,
    required int amountCents,
    required _ilz5x00w.TransactionType type,
    required _ih05epmw.TransactionCategory category,
    String? note,
    required String accountName,
    required DateTime occurredAt,
    required bool isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    required DateTime createdAt,
  }) = _LedgerTransactionImpl;

  factory LedgerTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerTransaction(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      title: jsonSerialization['title'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
      type: _ilz5x00w.TransactionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      category: _ih05epmw.TransactionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      accountName: jsonSerialization['accountName'] as String,
      occurredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
      isRecurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isRecurring'],
      ),
      linkedGoalId: jsonSerialization['linkedGoalId'] as int?,
      linkedSubscriptionId: jsonSerialization['linkedSubscriptionId'] as int?,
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

  String title;

  int amountCents;

  _ilz5x00w.TransactionType type;

  _ih05epmw.TransactionCategory category;

  String? note;

  String accountName;

  DateTime occurredAt;

  bool isRecurring;

  int? linkedGoalId;

  int? linkedSubscriptionId;

  DateTime createdAt;

  /// Returns a shallow copy of this [LedgerTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerTransaction copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? title,
    int? amountCents,
    _ilz5x00w.TransactionType? type,
    _ih05epmw.TransactionCategory? category,
    String? note,
    String? accountName,
    DateTime? occurredAt,
    bool? isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerTransaction',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'amountCents': amountCents,
      'type': type.toJson(),
      'category': category.toJson(),
      if (note != null) 'note': note,
      'accountName': accountName,
      'occurredAt': occurredAt.toJson(),
      'isRecurring': isRecurring,
      if (linkedGoalId != null) 'linkedGoalId': linkedGoalId,
      if (linkedSubscriptionId != null)
        'linkedSubscriptionId': linkedSubscriptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerTransaction',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'amountCents': amountCents,
      'type': type.toJson(),
      'category': category.toJson(),
      if (note != null) 'note': note,
      'accountName': accountName,
      'occurredAt': occurredAt.toJson(),
      'isRecurring': isRecurring,
      if (linkedGoalId != null) 'linkedGoalId': linkedGoalId,
      if (linkedSubscriptionId != null)
        'linkedSubscriptionId': linkedSubscriptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerTransactionImpl extends LedgerTransaction {
  _LedgerTransactionImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String title,
    required int amountCents,
    required _ilz5x00w.TransactionType type,
    required _ih05epmw.TransactionCategory category,
    String? note,
    required String accountName,
    required DateTime occurredAt,
    required bool isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         title: title,
         amountCents: amountCents,
         type: type,
         category: category,
         note: note,
         accountName: accountName,
         occurredAt: occurredAt,
         isRecurring: isRecurring,
         linkedGoalId: linkedGoalId,
         linkedSubscriptionId: linkedSubscriptionId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LedgerTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerTransaction copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? title,
    int? amountCents,
    _ilz5x00w.TransactionType? type,
    _ih05epmw.TransactionCategory? category,
    Object? note = _Undefined,
    String? accountName,
    DateTime? occurredAt,
    bool? isRecurring,
    Object? linkedGoalId = _Undefined,
    Object? linkedSubscriptionId = _Undefined,
    DateTime? createdAt,
  }) {
    return LedgerTransaction(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      amountCents: amountCents ?? this.amountCents,
      type: type ?? this.type,
      category: category ?? this.category,
      note: note is String? ? note : this.note,
      accountName: accountName ?? this.accountName,
      occurredAt: occurredAt ?? this.occurredAt,
      isRecurring: isRecurring ?? this.isRecurring,
      linkedGoalId: linkedGoalId is int? ? linkedGoalId : this.linkedGoalId,
      linkedSubscriptionId: linkedSubscriptionId is int?
          ? linkedSubscriptionId
          : this.linkedSubscriptionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
