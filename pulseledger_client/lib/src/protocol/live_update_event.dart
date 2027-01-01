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

/// Real-time change event broadcast over Serverpod messages / Redis pub-sub.
abstract class LiveUpdateEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveUpdateEvent._({
    required this.eventType,
    this.entityId,
    required this.message,
    required this.timestamp,
  });

  factory LiveUpdateEvent({
    required String eventType,
    int? entityId,
    required String message,
    required DateTime timestamp,
  }) = _LiveUpdateEventImpl;

  factory LiveUpdateEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveUpdateEvent(
      eventType: jsonSerialization['eventType'] as String,
      entityId: jsonSerialization['entityId'] as int?,
      message: jsonSerialization['message'] as String,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String eventType;

  int? entityId;

  String message;

  DateTime timestamp;

  /// Returns a shallow copy of this [LiveUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveUpdateEvent copyWith({
    String? eventType,
    int? entityId,
    String? message,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveUpdateEvent',
      'eventType': eventType,
      if (entityId != null) 'entityId': entityId,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveUpdateEvent',
      'eventType': eventType,
      if (entityId != null) 'entityId': entityId,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LiveUpdateEventImpl extends LiveUpdateEvent {
  _LiveUpdateEventImpl({
    required String eventType,
    int? entityId,
    required String message,
    required DateTime timestamp,
  }) : super._(
         eventType: eventType,
         entityId: entityId,
         message: message,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [LiveUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveUpdateEvent copyWith({
    String? eventType,
    Object? entityId = _Undefined,
    String? message,
    DateTime? timestamp,
  }) {
    return LiveUpdateEvent(
      eventType: eventType ?? this.eventType,
      entityId: entityId is int? ? entityId : this.entityId,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
