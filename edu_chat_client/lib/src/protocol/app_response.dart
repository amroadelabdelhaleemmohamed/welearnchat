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

abstract class AppResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppResponse._({
    required this.ok,
    this.code,
    this.text,
    this.count,
  });

  factory AppResponse({
    required bool ok,
    String? code,
    String? text,
    int? count,
  }) = _AppResponseImpl;

  factory AppResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppResponse(
      ok: _isc.BoolJsonExtension.fromJson(jsonSerialization['ok']),
      code: jsonSerialization['code'] as String?,
      text: jsonSerialization['text'] as String?,
      count: jsonSerialization['count'] as int?,
    );
  }

  bool ok;

  String? code;

  String? text;

  int? count;

  /// Returns a shallow copy of this [AppResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppResponse copyWith({
    bool? ok,
    String? code,
    String? text,
    int? count,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppResponse',
      'ok': ok,
      if (code != null) 'code': code,
      if (text != null) 'text': text,
      if (count != null) 'count': count,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppResponse',
      'ok': ok,
      if (code != null) 'code': code,
      if (text != null) 'text': text,
      if (count != null) 'count': count,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppResponseImpl extends AppResponse {
  _AppResponseImpl({
    required bool ok,
    String? code,
    String? text,
    int? count,
  }) : super._(
         ok: ok,
         code: code,
         text: text,
         count: count,
       );

  /// Returns a shallow copy of this [AppResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppResponse copyWith({
    bool? ok,
    Object? code = _Undefined,
    Object? text = _Undefined,
    Object? count = _Undefined,
  }) {
    return AppResponse(
      ok: ok ?? this.ok,
      code: code is String? ? code : this.code,
      text: text is String? ? text : this.text,
      count: count is int? ? count : this.count,
    );
  }
}
