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
import 'currency_code.dart' as _ifmcd1db;

/// Per-user preferences for display currency, profile name, and targets.
abstract class UserPreference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserPreference._({
    this.id,
    required this.ownerId,
    required this.displayName,
    required this.currency,
    required this.monthlyIncomeTargetCents,
    required this.darkModeEnabled,
    required this.updatedAt,
  });

  factory UserPreference({
    int? id,
    required _isc.UuidValue ownerId,
    required String displayName,
    required _ifmcd1db.CurrencyCode currency,
    required int monthlyIncomeTargetCents,
    required bool darkModeEnabled,
    required DateTime updatedAt,
  }) = _UserPreferenceImpl;

  factory UserPreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPreference(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      currency: _ifmcd1db.CurrencyCode.fromJson(
        (jsonSerialization['currency'] as String),
      ),
      monthlyIncomeTargetCents:
          jsonSerialization['monthlyIncomeTargetCents'] as int,
      darkModeEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['darkModeEnabled'],
      ),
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

  String displayName;

  _ifmcd1db.CurrencyCode currency;

  int monthlyIncomeTargetCents;

  bool darkModeEnabled;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserPreference copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? displayName,
    _ifmcd1db.CurrencyCode? currency,
    int? monthlyIncomeTargetCents,
    bool? darkModeEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'displayName': displayName,
      'currency': currency.toJson(),
      'monthlyIncomeTargetCents': monthlyIncomeTargetCents,
      'darkModeEnabled': darkModeEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'displayName': displayName,
      'currency': currency.toJson(),
      'monthlyIncomeTargetCents': monthlyIncomeTargetCents,
      'darkModeEnabled': darkModeEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserPreferenceImpl extends UserPreference {
  _UserPreferenceImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String displayName,
    required _ifmcd1db.CurrencyCode currency,
    required int monthlyIncomeTargetCents,
    required bool darkModeEnabled,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         displayName: displayName,
         currency: currency,
         monthlyIncomeTargetCents: monthlyIncomeTargetCents,
         darkModeEnabled: darkModeEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserPreference copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? displayName,
    _ifmcd1db.CurrencyCode? currency,
    int? monthlyIncomeTargetCents,
    bool? darkModeEnabled,
    DateTime? updatedAt,
  }) {
    return UserPreference(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      displayName: displayName ?? this.displayName,
      currency: currency ?? this.currency,
      monthlyIncomeTargetCents:
          monthlyIncomeTargetCents ?? this.monthlyIncomeTargetCents,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
