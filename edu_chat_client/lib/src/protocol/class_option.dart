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

abstract class ClassOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClassOption._({
    required this.id,
    required this.name,
    this.gradeLevel,
    required this.academicYear,
  });

  factory ClassOption({
    required _isc.UuidValue id,
    required String name,
    String? gradeLevel,
    required String academicYear,
  }) = _ClassOptionImpl;

  factory ClassOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClassOption(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      gradeLevel: jsonSerialization['gradeLevel'] as String?,
      academicYear: jsonSerialization['academicYear'] as String,
    );
  }

  _isc.UuidValue id;

  String name;

  String? gradeLevel;

  String academicYear;

  /// Returns a shallow copy of this [ClassOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClassOption copyWith({
    _isc.UuidValue? id,
    String? name,
    String? gradeLevel,
    String? academicYear,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClassOption',
      'id': id.toJson(),
      'name': name,
      if (gradeLevel != null) 'gradeLevel': gradeLevel,
      'academicYear': academicYear,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClassOption',
      'id': id.toJson(),
      'name': name,
      if (gradeLevel != null) 'gradeLevel': gradeLevel,
      'academicYear': academicYear,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClassOptionImpl extends ClassOption {
  _ClassOptionImpl({
    required _isc.UuidValue id,
    required String name,
    String? gradeLevel,
    required String academicYear,
  }) : super._(
         id: id,
         name: name,
         gradeLevel: gradeLevel,
         academicYear: academicYear,
       );

  /// Returns a shallow copy of this [ClassOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClassOption copyWith({
    _isc.UuidValue? id,
    String? name,
    Object? gradeLevel = _Undefined,
    String? academicYear,
  }) {
    return ClassOption(
      id: id ?? this.id,
      name: name ?? this.name,
      gradeLevel: gradeLevel is String? ? gradeLevel : this.gradeLevel,
      academicYear: academicYear ?? this.academicYear,
    );
  }
}
