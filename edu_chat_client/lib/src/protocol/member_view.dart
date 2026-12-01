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
import 'room_member.dart' as _ii94tgib;

abstract class MemberView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemberView._({
    required this.member,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.instituteName,
    this.departmentName,
    this.regionName,
  });

  factory MemberView({
    required _ii94tgib.RoomMember member,
    required String fullName,
    required String email,
    String? phoneNumber,
    String? instituteName,
    String? departmentName,
    String? regionName,
  }) = _MemberViewImpl;

  factory MemberView.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberView(
      member: _izmgnang.Protocol().deserialize<_ii94tgib.RoomMember>(
        jsonSerialization['member'],
      ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phoneNumber: jsonSerialization['phoneNumber'] as String?,
      instituteName: jsonSerialization['instituteName'] as String?,
      departmentName: jsonSerialization['departmentName'] as String?,
      regionName: jsonSerialization['regionName'] as String?,
    );
  }

  _ii94tgib.RoomMember member;

  String fullName;

  String email;

  String? phoneNumber;

  String? instituteName;

  String? departmentName;

  String? regionName;

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemberView copyWith({
    _ii94tgib.RoomMember? member,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? instituteName,
    String? departmentName,
    String? regionName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberView',
      'member': member.toJson(),
      'fullName': fullName,
      'email': email,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      if (instituteName != null) 'instituteName': instituteName,
      if (departmentName != null) 'departmentName': departmentName,
      if (regionName != null) 'regionName': regionName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberView',
      'member': member.toJsonForProtocol(),
      'fullName': fullName,
      'email': email,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      if (instituteName != null) 'instituteName': instituteName,
      if (departmentName != null) 'departmentName': departmentName,
      if (regionName != null) 'regionName': regionName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemberViewImpl extends MemberView {
  _MemberViewImpl({
    required _ii94tgib.RoomMember member,
    required String fullName,
    required String email,
    String? phoneNumber,
    String? instituteName,
    String? departmentName,
    String? regionName,
  }) : super._(
         member: member,
         fullName: fullName,
         email: email,
         phoneNumber: phoneNumber,
         instituteName: instituteName,
         departmentName: departmentName,
         regionName: regionName,
       );

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemberView copyWith({
    _ii94tgib.RoomMember? member,
    String? fullName,
    String? email,
    Object? phoneNumber = _Undefined,
    Object? instituteName = _Undefined,
    Object? departmentName = _Undefined,
    Object? regionName = _Undefined,
  }) {
    return MemberView(
      member: member ?? this.member.copyWith(),
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber is String? ? phoneNumber : this.phoneNumber,
      instituteName: instituteName is String?
          ? instituteName
          : this.instituteName,
      departmentName: departmentName is String?
          ? departmentName
          : this.departmentName,
      regionName: regionName is String? ? regionName : this.regionName,
    );
  }
}
