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

abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.authUserId,
    required this.email,
    required this.fullName,
    required this.role,
    required this.isActive,
    this.instituteName,
    this.departmentName,
    this.regionName,
    this.phoneNumber,
    required this.createdAt,
  });

  factory AppUser({
    _isc.UuidValue? id,
    required String authUserId,
    required String email,
    required String fullName,
    required _iiuiw5y4.AppRole role,
    required bool isActive,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
    required DateTime createdAt,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      authUserId: jsonSerialization['authUserId'] as String,
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      role: _iiuiw5y4.AppRole.fromJson((jsonSerialization['role'] as String)),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      instituteName: jsonSerialization['instituteName'] as String?,
      departmentName: jsonSerialization['departmentName'] as String?,
      regionName: jsonSerialization['regionName'] as String?,
      phoneNumber: jsonSerialization['phoneNumber'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String authUserId;

  String email;

  String fullName;

  _iiuiw5y4.AppRole role;

  bool isActive;

  String? instituteName;

  String? departmentName;

  String? regionName;

  String? phoneNumber;

  DateTime createdAt;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? authUserId,
    String? email,
    String? fullName,
    _iiuiw5y4.AppRole? role,
    bool? isActive,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id?.toJson(),
      'authUserId': authUserId,
      'email': email,
      'fullName': fullName,
      'role': role.toJson(),
      'isActive': isActive,
      if (instituteName != null) 'instituteName': instituteName,
      if (departmentName != null) 'departmentName': departmentName,
      if (regionName != null) 'regionName': regionName,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id?.toJson(),
      'authUserId': authUserId,
      'email': email,
      'fullName': fullName,
      'role': role.toJson(),
      'isActive': isActive,
      if (instituteName != null) 'instituteName': instituteName,
      if (departmentName != null) 'departmentName': departmentName,
      if (regionName != null) 'regionName': regionName,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    _isc.UuidValue? id,
    required String authUserId,
    required String email,
    required String fullName,
    required _iiuiw5y4.AppRole role,
    required bool isActive,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         fullName: fullName,
         role: role,
         isActive: isActive,
         instituteName: instituteName,
         departmentName: departmentName,
         regionName: regionName,
         phoneNumber: phoneNumber,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? authUserId,
    String? email,
    String? fullName,
    _iiuiw5y4.AppRole? role,
    bool? isActive,
    Object? instituteName = _Undefined,
    Object? departmentName = _Undefined,
    Object? regionName = _Undefined,
    Object? phoneNumber = _Undefined,
    DateTime? createdAt,
  }) {
    return AppUser(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      authUserId: authUserId ?? this.authUserId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      instituteName: instituteName is String?
          ? instituteName
          : this.instituteName,
      departmentName: departmentName is String?
          ? departmentName
          : this.departmentName,
      regionName: regionName is String? ? regionName : this.regionName,
      phoneNumber: phoneNumber is String? ? phoneNumber : this.phoneNumber,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
