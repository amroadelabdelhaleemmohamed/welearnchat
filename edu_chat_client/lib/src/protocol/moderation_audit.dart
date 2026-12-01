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

abstract class ModerationAudit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationAudit._({
    this.id,
    required this.actorId,
    required this.actorName,
    this.roomId,
    required this.action,
    this.targetType,
    this.targetId,
    this.details,
    required this.createdAt,
  });

  factory ModerationAudit({
    _isc.UuidValue? id,
    required _isc.UuidValue actorId,
    required String actorName,
    _isc.UuidValue? roomId,
    required String action,
    String? targetType,
    String? targetId,
    String? details,
    required DateTime createdAt,
  }) = _ModerationAuditImpl;

  factory ModerationAudit.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationAudit(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      actorId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['actorId'],
      ),
      actorName: jsonSerialization['actorName'] as String,
      roomId: jsonSerialization['roomId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      action: jsonSerialization['action'] as String,
      targetType: jsonSerialization['targetType'] as String?,
      targetId: jsonSerialization['targetId'] as String?,
      details: jsonSerialization['details'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue actorId;

  String actorName;

  _isc.UuidValue? roomId;

  String action;

  String? targetType;

  String? targetId;

  String? details;

  DateTime createdAt;

  /// Returns a shallow copy of this [ModerationAudit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationAudit copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? actorId,
    String? actorName,
    _isc.UuidValue? roomId = const _isc.$UndefinedUuidValue(),
    String? action,
    String? targetType,
    String? targetId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationAudit',
      if (id != null) 'id': id?.toJson(),
      'actorId': actorId.toJson(),
      'actorName': actorName,
      if (roomId != null) 'roomId': roomId?.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationAudit',
      if (id != null) 'id': id?.toJson(),
      'actorId': actorId.toJson(),
      'actorName': actorName,
      if (roomId != null) 'roomId': roomId?.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationAuditImpl extends ModerationAudit {
  _ModerationAuditImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue actorId,
    required String actorName,
    _isc.UuidValue? roomId,
    required String action,
    String? targetType,
    String? targetId,
    String? details,
    required DateTime createdAt,
  }) : super._(
         id: id,
         actorId: actorId,
         actorName: actorName,
         roomId: roomId,
         action: action,
         targetType: targetType,
         targetId: targetId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationAudit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationAudit copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? actorId,
    String? actorName,
    _isc.UuidValue? roomId = const _isc.$UndefinedUuidValue(),
    String? action,
    Object? targetType = _Undefined,
    Object? targetId = _Undefined,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ModerationAudit(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      actorId: actorId ?? this.actorId,
      actorName: actorName ?? this.actorName,
      roomId: roomId is _isc.UndefinedSentinel ? this.roomId : roomId,
      action: action ?? this.action,
      targetType: targetType is String? ? targetType : this.targetType,
      targetId: targetId is String? ? targetId : this.targetId,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
