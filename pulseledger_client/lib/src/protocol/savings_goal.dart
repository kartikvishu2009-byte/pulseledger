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

/// Personal savings target with progress tracking.
abstract class SavingsGoal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavingsGoal._({
    this.id,
    required this.ownerId,
    required this.name,
    required this.targetCents,
    required this.savedCents,
    this.deadline,
    required this.colorHex,
    required this.iconKey,
    required this.createdAt,
  });

  factory SavingsGoal({
    int? id,
    required _isc.UuidValue ownerId,
    required String name,
    required int targetCents,
    required int savedCents,
    DateTime? deadline,
    required String colorHex,
    required String iconKey,
    required DateTime createdAt,
  }) = _SavingsGoalImpl;

  factory SavingsGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavingsGoal(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      name: jsonSerialization['name'] as String,
      targetCents: jsonSerialization['targetCents'] as int,
      savedCents: jsonSerialization['savedCents'] as int,
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      colorHex: jsonSerialization['colorHex'] as String,
      iconKey: jsonSerialization['iconKey'] as String,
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

  int targetCents;

  int savedCents;

  DateTime? deadline;

  String colorHex;

  String iconKey;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavingsGoal copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? name,
    int? targetCents,
    int? savedCents,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    String? colorHex,
    String? iconKey,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'name': name,
      'targetCents': targetCents,
      'savedCents': savedCents,
      if (deadline != null) 'deadline': deadline?.toJson(),
      'colorHex': colorHex,
      'iconKey': iconKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'name': name,
      'targetCents': targetCents,
      'savedCents': savedCents,
      if (deadline != null) 'deadline': deadline?.toJson(),
      'colorHex': colorHex,
      'iconKey': iconKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavingsGoalImpl extends SavingsGoal {
  _SavingsGoalImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String name,
    required int targetCents,
    required int savedCents,
    DateTime? deadline,
    required String colorHex,
    required String iconKey,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         name: name,
         targetCents: targetCents,
         savedCents: savedCents,
         deadline: deadline,
         colorHex: colorHex,
         iconKey: iconKey,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavingsGoal copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? name,
    int? targetCents,
    int? savedCents,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    String? colorHex,
    String? iconKey,
    DateTime? createdAt,
  }) {
    return SavingsGoal(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      targetCents: targetCents ?? this.targetCents,
      savedCents: savedCents ?? this.savedCents,
      deadline: deadline is _isc.UndefinedSentinel ? this.deadline : deadline,
      colorHex: colorHex ?? this.colorHex,
      iconKey: iconKey ?? this.iconKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
