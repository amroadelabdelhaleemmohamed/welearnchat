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
import 'message_status.dart' as _i9mycug0;
import 'message_type.dart' as _iviomnvr;

abstract class ChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChatMessage._({
    this.id,
    required this.roomId,
    required this.senderId,
    required this.senderName,
    this.senderRole,
    this.subjectName,
    required this.content,
    required this.status,
    required this.type,
    this.moderatedBy,
    this.moderatedAt,
    this.hiddenReason,
    required this.createdAt,
    this.deletedAt,
  });

  factory ChatMessage({
    _isc.UuidValue? id,
    required _isc.UuidValue roomId,
    required _isc.UuidValue senderId,
    required String senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    required String content,
    required _i9mycug0.MessageStatus status,
    required _iviomnvr.MessageType type,
    _isc.UuidValue? moderatedBy,
    DateTime? moderatedAt,
    String? hiddenReason,
    required DateTime createdAt,
    DateTime? deletedAt,
  }) = _ChatMessageImpl;

  factory ChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessage(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      senderId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['senderId'],
      ),
      senderName: jsonSerialization['senderName'] as String,
      senderRole: jsonSerialization['senderRole'] == null
          ? null
          : _iiuiw5y4.AppRole.fromJson(
              (jsonSerialization['senderRole'] as String),
            ),
      subjectName: jsonSerialization['subjectName'] as String?,
      content: jsonSerialization['content'] as String,
      status: _i9mycug0.MessageStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      type: _iviomnvr.MessageType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      moderatedBy: jsonSerialization['moderatedBy'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['moderatedBy'],
            ),
      moderatedAt: jsonSerialization['moderatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['moderatedAt'],
            ),
      hiddenReason: jsonSerialization['hiddenReason'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      deletedAt: jsonSerialization['deletedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deletedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue roomId;

  _isc.UuidValue senderId;

  String senderName;

  _iiuiw5y4.AppRole? senderRole;

  String? subjectName;

  String content;

  _i9mycug0.MessageStatus status;

  _iviomnvr.MessageType type;

  _isc.UuidValue? moderatedBy;

  DateTime? moderatedAt;

  String? hiddenReason;

  DateTime createdAt;

  DateTime? deletedAt;

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChatMessage copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? roomId,
    _isc.UuidValue? senderId,
    String? senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    String? content,
    _i9mycug0.MessageStatus? status,
    _iviomnvr.MessageType? type,
    _isc.UuidValue? moderatedBy = const _isc.$UndefinedUuidValue(),
    DateTime? moderatedAt = const _isc.$UndefinedDateTime(),
    String? hiddenReason,
    DateTime? createdAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'senderId': senderId.toJson(),
      'senderName': senderName,
      if (senderRole != null) 'senderRole': senderRole?.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'content': content,
      'status': status.toJson(),
      'type': type.toJson(),
      if (moderatedBy != null) 'moderatedBy': moderatedBy?.toJson(),
      if (moderatedAt != null) 'moderatedAt': moderatedAt?.toJson(),
      if (hiddenReason != null) 'hiddenReason': hiddenReason,
      'createdAt': createdAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'senderId': senderId.toJson(),
      'senderName': senderName,
      if (senderRole != null) 'senderRole': senderRole?.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'content': content,
      'status': status.toJson(),
      'type': type.toJson(),
      if (moderatedBy != null) 'moderatedBy': moderatedBy?.toJson(),
      if (moderatedAt != null) 'moderatedAt': moderatedAt?.toJson(),
      if (hiddenReason != null) 'hiddenReason': hiddenReason,
      'createdAt': createdAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatMessageImpl extends ChatMessage {
  _ChatMessageImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue roomId,
    required _isc.UuidValue senderId,
    required String senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    required String content,
    required _i9mycug0.MessageStatus status,
    required _iviomnvr.MessageType type,
    _isc.UuidValue? moderatedBy,
    DateTime? moderatedAt,
    String? hiddenReason,
    required DateTime createdAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         senderId: senderId,
         senderName: senderName,
         senderRole: senderRole,
         subjectName: subjectName,
         content: content,
         status: status,
         type: type,
         moderatedBy: moderatedBy,
         moderatedAt: moderatedAt,
         hiddenReason: hiddenReason,
         createdAt: createdAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChatMessage copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? roomId,
    _isc.UuidValue? senderId,
    String? senderName,
    Object? senderRole = _Undefined,
    Object? subjectName = _Undefined,
    String? content,
    _i9mycug0.MessageStatus? status,
    _iviomnvr.MessageType? type,
    _isc.UuidValue? moderatedBy = const _isc.$UndefinedUuidValue(),
    DateTime? moderatedAt = const _isc.$UndefinedDateTime(),
    Object? hiddenReason = _Undefined,
    DateTime? createdAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ChatMessage(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      roomId: roomId ?? this.roomId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderRole: senderRole is _iiuiw5y4.AppRole?
          ? senderRole
          : this.senderRole,
      subjectName: subjectName is String? ? subjectName : this.subjectName,
      content: content ?? this.content,
      status: status ?? this.status,
      type: type ?? this.type,
      moderatedBy: moderatedBy is _isc.UndefinedSentinel
          ? this.moderatedBy
          : moderatedBy,
      moderatedAt: moderatedAt is _isc.UndefinedSentinel
          ? this.moderatedAt
          : moderatedAt,
      hiddenReason: hiddenReason is String? ? hiddenReason : this.hiddenReason,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt is _isc.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
    );
  }
}
