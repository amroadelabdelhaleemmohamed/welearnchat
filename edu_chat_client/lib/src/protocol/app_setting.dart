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

abstract class AppSetting
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppSetting._({
    this.id,
    required this.key,
    required this.value,
    required this.updatedAt,
  });

  factory AppSetting({
    _isc.UuidValue? id,
    required String key,
    required String value,
    required DateTime updatedAt,
  }) = _AppSettingImpl;

  factory AppSetting.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppSetting(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      key: jsonSerialization['key'] as String,
      value: jsonSerialization['value'] as String,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String key;

  String value;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AppSetting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppSetting copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? key,
    String? value,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppSetting',
      if (id != null) 'id': id?.toJson(),
      'key': key,
      'value': value,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppSetting',
      if (id != null) 'id': id?.toJson(),
      'key': key,
      'value': value,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppSettingImpl extends AppSetting {
  _AppSettingImpl({
    _isc.UuidValue? id,
    required String key,
    required String value,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         key: key,
         value: value,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppSetting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppSetting copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? key,
    String? value,
    DateTime? updatedAt,
  }) {
    return AppSetting(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
