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
import 'room_type.dart' as _i9yrvusu;
import 'student_message_policy.dart' as _i3iw49w5;

abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Room._({
    this.id,
    required this.schoolId,
    required this.type,
    required this.name,
    this.gradeLevel,
    required this.academicYear,
    required this.isOpen,
    required this.studentMessagePolicy,
    this.joinCode,
    this.joinCodeRotatedAt,
    this.contactPhone,
    required this.createdAt,
  });

  factory Room({
    _isc.UuidValue? id,
    required _isc.UuidValue schoolId,
    required _i9yrvusu.RoomType type,
    required String name,
    String? gradeLevel,
    required String academicYear,
    required bool isOpen,
    required _i3iw49w5.StudentMessagePolicy studentMessagePolicy,
    String? joinCode,
    DateTime? joinCodeRotatedAt,
    String? contactPhone,
    required DateTime createdAt,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      schoolId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['schoolId'],
      ),
      type: _i9yrvusu.RoomType.fromJson((jsonSerialization['type'] as String)),
      name: jsonSerialization['name'] as String,
      gradeLevel: jsonSerialization['gradeLevel'] as String?,
      academicYear: jsonSerialization['academicYear'] as String,
      isOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      studentMessagePolicy: _i3iw49w5.StudentMessagePolicy.fromJson(
        (jsonSerialization['studentMessagePolicy'] as String),
      ),
      joinCode: jsonSerialization['joinCode'] as String?,
      joinCodeRotatedAt: jsonSerialization['joinCodeRotatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['joinCodeRotatedAt'],
            ),
      contactPhone: jsonSerialization['contactPhone'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue schoolId;

  _i9yrvusu.RoomType type;

  String name;

  String? gradeLevel;

  String academicYear;

  bool isOpen;

  _i3iw49w5.StudentMessagePolicy studentMessagePolicy;

  String? joinCode;

  DateTime? joinCodeRotatedAt;

  String? contactPhone;

  DateTime createdAt;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? schoolId,
    _i9yrvusu.RoomType? type,
    String? name,
    String? gradeLevel,
    String? academicYear,
    bool? isOpen,
    _i3iw49w5.StudentMessagePolicy? studentMessagePolicy,
    String? joinCode,
    DateTime? joinCodeRotatedAt = const _isc.$UndefinedDateTime(),
    String? contactPhone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id?.toJson(),
      'schoolId': schoolId.toJson(),
      'type': type.toJson(),
      'name': name,
      if (gradeLevel != null) 'gradeLevel': gradeLevel,
      'academicYear': academicYear,
      'isOpen': isOpen,
      'studentMessagePolicy': studentMessagePolicy.toJson(),
      if (joinCode != null) 'joinCode': joinCode,
      if (joinCodeRotatedAt != null)
        'joinCodeRotatedAt': joinCodeRotatedAt?.toJson(),
      if (contactPhone != null) 'contactPhone': contactPhone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id?.toJson(),
      'schoolId': schoolId.toJson(),
      'type': type.toJson(),
      'name': name,
      if (gradeLevel != null) 'gradeLevel': gradeLevel,
      'academicYear': academicYear,
      'isOpen': isOpen,
      'studentMessagePolicy': studentMessagePolicy.toJson(),
      if (joinCode != null) 'joinCode': joinCode,
      if (joinCodeRotatedAt != null)
        'joinCodeRotatedAt': joinCodeRotatedAt?.toJson(),
      if (contactPhone != null) 'contactPhone': contactPhone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue schoolId,
    required _i9yrvusu.RoomType type,
    required String name,
    String? gradeLevel,
    required String academicYear,
    required bool isOpen,
    required _i3iw49w5.StudentMessagePolicy studentMessagePolicy,
    String? joinCode,
    DateTime? joinCodeRotatedAt,
    String? contactPhone,
    required DateTime createdAt,
  }) : super._(
         id: id,
         schoolId: schoolId,
         type: type,
         name: name,
         gradeLevel: gradeLevel,
         academicYear: academicYear,
         isOpen: isOpen,
         studentMessagePolicy: studentMessagePolicy,
         joinCode: joinCode,
         joinCodeRotatedAt: joinCodeRotatedAt,
         contactPhone: contactPhone,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Room copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? schoolId,
    _i9yrvusu.RoomType? type,
    String? name,
    Object? gradeLevel = _Undefined,
    String? academicYear,
    bool? isOpen,
    _i3iw49w5.StudentMessagePolicy? studentMessagePolicy,
    Object? joinCode = _Undefined,
    DateTime? joinCodeRotatedAt = const _isc.$UndefinedDateTime(),
    Object? contactPhone = _Undefined,
    DateTime? createdAt,
  }) {
    return Room(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      schoolId: schoolId ?? this.schoolId,
      type: type ?? this.type,
      name: name ?? this.name,
      gradeLevel: gradeLevel is String? ? gradeLevel : this.gradeLevel,
      academicYear: academicYear ?? this.academicYear,
      isOpen: isOpen ?? this.isOpen,
      studentMessagePolicy: studentMessagePolicy ?? this.studentMessagePolicy,
      joinCode: joinCode is String? ? joinCode : this.joinCode,
      joinCodeRotatedAt: joinCodeRotatedAt is _isc.UndefinedSentinel
          ? this.joinCodeRotatedAt
          : joinCodeRotatedAt,
      contactPhone: contactPhone is String? ? contactPhone : this.contactPhone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
