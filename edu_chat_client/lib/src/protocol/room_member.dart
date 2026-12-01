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
import 'app_role.dart' as _iiuiw5y4;
import 'member_status.dart' as _iolegqnm;

abstract class RoomMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomMember._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.role,
    this.subjectName,
    required this.status,
    this.frozenUntil,
    required this.joinedAt,
    this.lastReadAt,
    this.lastReadMessageId,
    this.studentMessagesVisibleOn,
    this.removedAt,
    this.removedBy,
  });

  factory RoomMember({
    _isc.UuidValue? id,
    required _isc.UuidValue roomId,
    required _isc.UuidValue userId,
    required _iiuiw5y4.AppRole role,
    String? subjectName,
    required _iolegqnm.MemberStatus status,
    DateTime? frozenUntil,
    required DateTime joinedAt,
    DateTime? lastReadAt,
    _isc.UuidValue? lastReadMessageId,
    String? studentMessagesVisibleOn,
    DateTime? removedAt,
    _isc.UuidValue? removedBy,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      role: _iiuiw5y4.AppRole.fromJson((jsonSerialization['role'] as String)),
      subjectName: jsonSerialization['subjectName'] as String?,
      status: _iolegqnm.MemberStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      frozenUntil: jsonSerialization['frozenUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['frozenUntil'],
            ),
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
      lastReadAt: jsonSerialization['lastReadAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastReadAt'],
            ),
      lastReadMessageId: jsonSerialization['lastReadMessageId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['lastReadMessageId'],
            ),
      studentMessagesVisibleOn:
          jsonSerialization['studentMessagesVisibleOn'] as String?,
      removedAt: jsonSerialization['removedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['removedAt']),
      removedBy: jsonSerialization['removedBy'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['removedBy'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue roomId;

  _isc.UuidValue userId;

  _iiuiw5y4.AppRole role;

  String? subjectName;

  _iolegqnm.MemberStatus status;

  DateTime? frozenUntil;

  DateTime joinedAt;

  DateTime? lastReadAt;

  _isc.UuidValue? lastReadMessageId;

  String? studentMessagesVisibleOn;

  DateTime? removedAt;

  _isc.UuidValue? removedBy;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomMember copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? roomId,
    _isc.UuidValue? userId,
    _iiuiw5y4.AppRole? role,
    String? subjectName,
    _iolegqnm.MemberStatus? status,
    DateTime? frozenUntil = const _isc.$UndefinedDateTime(),
    DateTime? joinedAt,
    DateTime? lastReadAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? lastReadMessageId = const _isc.$UndefinedUuidValue(),
    String? studentMessagesVisibleOn,
    DateTime? removedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? removedBy = const _isc.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'role': role.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'status': status.toJson(),
      if (frozenUntil != null) 'frozenUntil': frozenUntil?.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (lastReadAt != null) 'lastReadAt': lastReadAt?.toJson(),
      if (lastReadMessageId != null)
        'lastReadMessageId': lastReadMessageId?.toJson(),
      if (studentMessagesVisibleOn != null)
        'studentMessagesVisibleOn': studentMessagesVisibleOn,
      if (removedAt != null) 'removedAt': removedAt?.toJson(),
      if (removedBy != null) 'removedBy': removedBy?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'role': role.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'status': status.toJson(),
      if (frozenUntil != null) 'frozenUntil': frozenUntil?.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (lastReadAt != null) 'lastReadAt': lastReadAt?.toJson(),
      if (lastReadMessageId != null)
        'lastReadMessageId': lastReadMessageId?.toJson(),
      if (studentMessagesVisibleOn != null)
        'studentMessagesVisibleOn': studentMessagesVisibleOn,
      if (removedAt != null) 'removedAt': removedAt?.toJson(),
      if (removedBy != null) 'removedBy': removedBy?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue roomId,
    required _isc.UuidValue userId,
    required _iiuiw5y4.AppRole role,
    String? subjectName,
    required _iolegqnm.MemberStatus status,
    DateTime? frozenUntil,
    required DateTime joinedAt,
    DateTime? lastReadAt,
    _isc.UuidValue? lastReadMessageId,
    String? studentMessagesVisibleOn,
    DateTime? removedAt,
    _isc.UuidValue? removedBy,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         role: role,
         subjectName: subjectName,
         status: status,
         frozenUntil: frozenUntil,
         joinedAt: joinedAt,
         lastReadAt: lastReadAt,
         lastReadMessageId: lastReadMessageId,
         studentMessagesVisibleOn: studentMessagesVisibleOn,
         removedAt: removedAt,
         removedBy: removedBy,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomMember copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? roomId,
    _isc.UuidValue? userId,
    _iiuiw5y4.AppRole? role,
    Object? subjectName = _Undefined,
    _iolegqnm.MemberStatus? status,
    DateTime? frozenUntil = const _isc.$UndefinedDateTime(),
    DateTime? joinedAt,
    DateTime? lastReadAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? lastReadMessageId = const _isc.$UndefinedUuidValue(),
    Object? studentMessagesVisibleOn = _Undefined,
    DateTime? removedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? removedBy = const _isc.$UndefinedUuidValue(),
  }) {
    return RoomMember(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      subjectName: subjectName is String? ? subjectName : this.subjectName,
      status: status ?? this.status,
      frozenUntil: frozenUntil is _isc.UndefinedSentinel
          ? this.frozenUntil
          : frozenUntil,
      joinedAt: joinedAt ?? this.joinedAt,
      lastReadAt: lastReadAt is _isc.UndefinedSentinel
          ? this.lastReadAt
          : lastReadAt,
      lastReadMessageId: lastReadMessageId is _isc.UndefinedSentinel
          ? this.lastReadMessageId
          : lastReadMessageId,
      studentMessagesVisibleOn: studentMessagesVisibleOn is String?
          ? studentMessagesVisibleOn
          : this.studentMessagesVisibleOn,
      removedAt: removedAt is _isc.UndefinedSentinel
          ? this.removedAt
          : removedAt,
      removedBy: removedBy is _isc.UndefinedSentinel
          ? this.removedBy
          : removedBy,
    );
  }
}
