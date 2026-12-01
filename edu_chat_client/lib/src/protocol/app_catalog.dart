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
import 'class_option.dart' as _iukc9k6v;

abstract class AppCatalog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppCatalog._({
    required this.classes,
    required this.needsAdmin,
  });

  factory AppCatalog({
    required List<_iukc9k6v.ClassOption> classes,
    required bool needsAdmin,
  }) = _AppCatalogImpl;

  factory AppCatalog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppCatalog(
      classes: _izmgnang.Protocol().deserialize<List<_iukc9k6v.ClassOption>>(
        jsonSerialization['classes'],
      ),
      needsAdmin: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['needsAdmin'],
      ),
    );
  }

  List<_iukc9k6v.ClassOption> classes;

  bool needsAdmin;

  /// Returns a shallow copy of this [AppCatalog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppCatalog copyWith({
    List<_iukc9k6v.ClassOption>? classes,
    bool? needsAdmin,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppCatalog',
      'classes': classes.toJson(valueToJson: (v) => v.toJson()),
      'needsAdmin': needsAdmin,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppCatalog',
      'classes': classes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'needsAdmin': needsAdmin,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppCatalogImpl extends AppCatalog {
  _AppCatalogImpl({
    required List<_iukc9k6v.ClassOption> classes,
    required bool needsAdmin,
  }) : super._(
         classes: classes,
         needsAdmin: needsAdmin,
       );

  /// Returns a shallow copy of this [AppCatalog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppCatalog copyWith({
    List<_iukc9k6v.ClassOption>? classes,
    bool? needsAdmin,
  }) {
    return AppCatalog(
      classes: classes ?? this.classes.map((e0) => e0.copyWith()).toList(),
      needsAdmin: needsAdmin ?? this.needsAdmin,
    );
  }
}
