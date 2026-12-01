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
import 'package:edu_chat_client/src/protocol/protocol.dart' as _izmgnang;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'chat_event_kind.dart' as _ipm0qbk1;
import 'chat_message.dart' as _ivuncx2e;
import 'member_status.dart' as _iolegqnm;

abstract class ChatEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChatEvent._({
    required this.kind,
    this.message,
    this.text,
    this.count,
    this.isOpen,
    this.memberStatus,
    this.frozenUntil,
  });

  factory ChatEvent({
    required _ipm0qbk1.ChatEventKind kind,
    _ivuncx2e.ChatMessage? message,
    String? text,
    int? count,
    bool? isOpen,
    _iolegqnm.MemberStatus? memberStatus,
    DateTime? frozenUntil,
  }) = _ChatEventImpl;

  factory ChatEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatEvent(
      kind: _ipm0qbk1.ChatEventKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      message: jsonSerialization['message'] == null
          ? null
          : _izmgnang.Protocol().deserialize<_ivuncx2e.ChatMessage>(
              jsonSerialization['message'],
            ),
      text: jsonSerialization['text'] as String?,
      count: jsonSerialization['count'] as int?,
      isOpen: jsonSerialization['isOpen'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      memberStatus: jsonSerialization['memberStatus'] == null
          ? null
          : _iolegqnm.MemberStatus.fromJson(
              (jsonSerialization['memberStatus'] as String),
            ),
      frozenUntil: jsonSerialization['frozenUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['frozenUntil'],
            ),
    );
  }

  _ipm0qbk1.ChatEventKind kind;

  _ivuncx2e.ChatMessage? message;

  String? text;

  int? count;

  bool? isOpen;

  _iolegqnm.MemberStatus? memberStatus;

  DateTime? frozenUntil;

  /// Returns a shallow copy of this [ChatEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChatEvent copyWith({
    _ipm0qbk1.ChatEventKind? kind,
    _ivuncx2e.ChatMessage? message = const _UndefinedChatEvent$message(),
    String? text,
    int? count,
    bool? isOpen,
    _iolegqnm.MemberStatus? memberStatus,
    DateTime? frozenUntil = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatEvent',
      'kind': kind.toJson(),
      if (message != null) 'message': message?.toJson(),
      if (text != null) 'text': text,
      if (count != null) 'count': count,
      if (isOpen != null) 'isOpen': isOpen,
      if (memberStatus != null) 'memberStatus': memberStatus?.toJson(),
      if (frozenUntil != null) 'frozenUntil': frozenUntil?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatEvent',
      'kind': kind.toJson(),
      if (message != null) 'message': message?.toJsonForProtocol(),
      if (text != null) 'text': text,
      if (count != null) 'count': count,
      if (isOpen != null) 'isOpen': isOpen,
      if (memberStatus != null) 'memberStatus': memberStatus?.toJson(),
      if (frozenUntil != null) 'frozenUntil': frozenUntil?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedChatEvent$message extends _isc.UndefinedSentinel
    implements _ivuncx2e.ChatMessage {
  const _UndefinedChatEvent$message();
}

class _ChatEventImpl extends ChatEvent {
  _ChatEventImpl({
    required _ipm0qbk1.ChatEventKind kind,
    _ivuncx2e.ChatMessage? message,
    String? text,
    int? count,
    bool? isOpen,
    _iolegqnm.MemberStatus? memberStatus,
    DateTime? frozenUntil,
  }) : super._(
         kind: kind,
         message: message,
         text: text,
         count: count,
         isOpen: isOpen,
         memberStatus: memberStatus,
         frozenUntil: frozenUntil,
       );

  /// Returns a shallow copy of this [ChatEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChatEvent copyWith({
    _ipm0qbk1.ChatEventKind? kind,
    _ivuncx2e.ChatMessage? message = const _UndefinedChatEvent$message(),
    Object? text = _Undefined,
    Object? count = _Undefined,
    Object? isOpen = _Undefined,
    Object? memberStatus = _Undefined,
    DateTime? frozenUntil = const _isc.$UndefinedDateTime(),
  }) {
    return ChatEvent(
      kind: kind ?? this.kind,
      message: message is _isc.UndefinedSentinel
          ? this.message?.copyWith()
          : message,
      text: text is String? ? text : this.text,
      count: count is int? ? count : this.count,
      isOpen: isOpen is bool? ? isOpen : this.isOpen,
      memberStatus: memberStatus is _iolegqnm.MemberStatus?
          ? memberStatus
          : this.memberStatus,
      frozenUntil: frozenUntil is _isc.UndefinedSentinel
          ? this.frozenUntil
          : frozenUntil,
    );
  }
}
