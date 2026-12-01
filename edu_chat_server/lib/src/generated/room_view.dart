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
import 'package:edu_chat_server/src/generated/protocol.dart' as _iofxb06f;
import 'package:serverpod/serverpod.dart' as _is;
import 'room.dart' as _ieflxecy;
import 'room_member.dart' as _ii94tgib;

abstract class RoomView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RoomView._({
    required this.room,
    this.member,
    required this.unreadCount,
    required this.pendingCount,
    required this.isChatEnabled,
  });

  factory RoomView({
    required _ieflxecy.Room room,
    _ii94tgib.RoomMember? member,
    required int unreadCount,
    required int pendingCount,
    required bool isChatEnabled,
  }) = _RoomViewImpl;

  factory RoomView.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomView(
      room: _iofxb06f.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      member: jsonSerialization['member'] == null
          ? null
          : _iofxb06f.Protocol().deserialize<_ii94tgib.RoomMember>(
              jsonSerialization['member'],
            ),
      unreadCount: jsonSerialization['unreadCount'] as int,
      pendingCount: jsonSerialization['pendingCount'] as int,
      isChatEnabled: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isChatEnabled'],
      ),
    );
  }

  _ieflxecy.Room room;

  _ii94tgib.RoomMember? member;

  int unreadCount;

  int pendingCount;

  bool isChatEnabled;

  /// Returns a shallow copy of this [RoomView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomView copyWith({
    _ieflxecy.Room? room,
    _ii94tgib.RoomMember? member = const _UndefinedRoomView$member(),
    int? unreadCount,
    int? pendingCount,
    bool? isChatEnabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomView',
      'room': room.toJson(),
      if (member != null) 'member': member?.toJson(),
      'unreadCount': unreadCount,
      'pendingCount': pendingCount,
      'isChatEnabled': isChatEnabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomView',
      'room': room.toJsonForProtocol(),
      if (member != null) 'member': member?.toJsonForProtocol(),
      'unreadCount': unreadCount,
      'pendingCount': pendingCount,
      'isChatEnabled': isChatEnabled,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedRoomView$member extends _is.UndefinedSentinel
    implements _ii94tgib.RoomMember {
  const _UndefinedRoomView$member();
}

class _RoomViewImpl extends RoomView {
  _RoomViewImpl({
    required _ieflxecy.Room room,
    _ii94tgib.RoomMember? member,
    required int unreadCount,
    required int pendingCount,
    required bool isChatEnabled,
  }) : super._(
         room: room,
         member: member,
         unreadCount: unreadCount,
         pendingCount: pendingCount,
         isChatEnabled: isChatEnabled,
       );

  /// Returns a shallow copy of this [RoomView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomView copyWith({
    _ieflxecy.Room? room,
    _ii94tgib.RoomMember? member = const _UndefinedRoomView$member(),
    int? unreadCount,
    int? pendingCount,
    bool? isChatEnabled,
  }) {
    return RoomView(
      room: room ?? this.room.copyWith(),
      member: member is _is.UndefinedSentinel
          ? this.member?.copyWith()
          : member,
      unreadCount: unreadCount ?? this.unreadCount,
      pendingCount: pendingCount ?? this.pendingCount,
      isChatEnabled: isChatEnabled ?? this.isChatEnabled,
    );
  }
}
