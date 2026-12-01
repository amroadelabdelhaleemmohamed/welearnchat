/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:edu_chat_server/src/generated/app_user.dart' as _i7sa8lab;
import 'package:edu_chat_server/src/generated/chat_message.dart' as _i4szgz7q;
import 'package:edu_chat_server/src/generated/member_view.dart' as _ij0nq8gg;
import 'package:edu_chat_server/src/generated/moderation_audit.dart'
    as _irrizl69;
import 'package:edu_chat_server/src/generated/room.dart' as _iajidbxj;
import 'package:edu_chat_server/src/generated/room_view.dart' as _i62luq5z;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'app_catalog.dart' as _i4j9upjv;
import 'app_exception.dart' as _it4z223c;
import 'app_response.dart' as _ickwrwud;
import 'app_role.dart' as _iiuiw5y4;
import 'app_setting.dart' as _ipbph7nv;
import 'app_user.dart' as _i2j2xfrn;
import 'chat_event.dart' as _imcxii60;
import 'chat_event_kind.dart' as _ipm0qbk1;
import 'chat_message.dart' as _ivuncx2e;
import 'class_option.dart' as _iukc9k6v;
import 'member_status.dart' as _iolegqnm;
import 'member_view.dart' as _iwpqxdug;
import 'message_status.dart' as _i9mycug0;
import 'message_type.dart' as _iviomnvr;
import 'moderation_audit.dart' as _iw9ekuo3;
import 'room.dart' as _ieflxecy;
import 'room_member.dart' as _ii94tgib;
import 'room_type.dart' as _i9yrvusu;
import 'room_view.dart' as _ivhokgt7;
import 'student_message_policy.dart' as _i3iw49w5;
export 'app_catalog.dart';
export 'app_exception.dart';
export 'app_response.dart';
export 'app_role.dart';
export 'app_setting.dart';
export 'app_user.dart';
export 'chat_event.dart';
export 'chat_event_kind.dart';
export 'chat_message.dart';
export 'class_option.dart';
export 'member_status.dart';
export 'member_view.dart';
export 'message_status.dart';
export 'message_type.dart';
export 'moderation_audit.dart';
export 'room.dart';
export 'room_member.dart';
export 'room_type.dart';
export 'room_view.dart';
export 'student_message_policy.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i4j9upjv.AppCatalog>,
          _is.getType<_it4z223c.AppException>,
          _is.getType<_ickwrwud.AppResponse>,
          _is.getType<_iiuiw5y4.AppRole>,
          _is.getType<_ipbph7nv.AppSetting>,
          _is.getType<_i2j2xfrn.AppUser>,
          _is.getType<_imcxii60.ChatEvent>,
          _is.getType<_ipm0qbk1.ChatEventKind>,
          _is.getType<_ivuncx2e.ChatMessage>,
          _is.getType<_iukc9k6v.ClassOption>,
          _is.getType<_iolegqnm.MemberStatus>,
          _is.getType<_iwpqxdug.MemberView>,
          _is.getType<_i9mycug0.MessageStatus>,
          _is.getType<_iviomnvr.MessageType>,
          _is.getType<_iw9ekuo3.ModerationAudit>,
          _is.getType<_ieflxecy.Room>,
          _is.getType<_ii94tgib.RoomMember>,
          _is.getType<_i9yrvusu.RoomType>,
          _is.getType<_ivhokgt7.RoomView>,
          _is.getType<_i3iw49w5.StudentMessagePolicy>,
          _is.getType<_i4j9upjv.AppCatalog?>,
          _is.getType<_it4z223c.AppException?>,
          _is.getType<_ickwrwud.AppResponse?>,
          _is.getType<_iiuiw5y4.AppRole?>,
          _is.getType<_ipbph7nv.AppSetting?>,
          _is.getType<_i2j2xfrn.AppUser?>,
          _is.getType<_imcxii60.ChatEvent?>,
          _is.getType<_ipm0qbk1.ChatEventKind?>,
          _is.getType<_ivuncx2e.ChatMessage?>,
          _is.getType<_iukc9k6v.ClassOption?>,
          _is.getType<_iolegqnm.MemberStatus?>,
          _is.getType<_iwpqxdug.MemberView?>,
          _is.getType<_i9mycug0.MessageStatus?>,
          _is.getType<_iviomnvr.MessageType?>,
          _is.getType<_iw9ekuo3.ModerationAudit?>,
          _is.getType<_ieflxecy.Room?>,
          _is.getType<_ii94tgib.RoomMember?>,
          _is.getType<_i9yrvusu.RoomType?>,
          _is.getType<_ivhokgt7.RoomView?>,
          _is.getType<_i3iw49w5.StudentMessagePolicy?>,
          _is.getType<List<_iukc9k6v.ClassOption>>,
          _is.getType<List<_iajidbxj.Room>>,
          _is.getType<List<_i7sa8lab.AppUser>>,
          _is.getType<List<_irrizl69.ModerationAudit>>,
          _is.getType<List<_i4szgz7q.ChatMessage>>,
          _is.getType<List<_is.UuidValue>>,
          _is.getType<List<_i62luq5z.RoomView>>,
          _is.getType<List<_ij0nq8gg.MemberView>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AppCatalog',
          'AppException',
          'AppResponse',
          'AppRole',
          'AppSetting',
          'AppUser',
          'ChatEvent',
          'ChatEventKind',
          'ChatMessage',
          'ClassOption',
          'MemberStatus',
          'MemberView',
          'MessageStatus',
          'MessageType',
          'ModerationAudit',
          'Room',
          'RoomMember',
          'RoomType',
          'RoomView',
          'StudentMessagePolicy',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_setting',
      dartName: 'AppSetting',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'key',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'value',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_setting_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'key',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppRole',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'instituteName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'departmentName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'regionName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'phoneNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'chat_message',
      dartName: 'ChatMessage',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'senderId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'senderName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'senderRole',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:AppRole?',
        ),
        _isp.ColumnDefinition(
          name: 'subjectName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MessageStatus',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MessageType',
        ),
        _isp.ColumnDefinition(
          name: 'moderatedBy',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'moderatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'hiddenReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'chat_message_room_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'chat_message_room_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'moderation_audit',
      dartName: 'ModerationAudit',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'targetId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'moderation_audit_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room',
      dartName: 'Room',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'schoolId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomType',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'gradeLevel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'academicYear',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isOpen',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'studentMessagePolicy',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StudentMessagePolicy',
        ),
        _isp.ColumnDefinition(
          name: 'joinCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'joinCodeRotatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'contactPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_join_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'joinCode',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room_member',
      dartName: 'RoomMember',
      schema: 'public',
      module: 'edu_chat',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppRole',
        ),
        _isp.ColumnDefinition(
          name: 'subjectName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemberStatus',
        ),
        _isp.ColumnDefinition(
          name: 'frozenUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'lastReadAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'lastReadMessageId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'studentMessagesVisibleOn',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'removedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'removedBy',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_member_room_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'room_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i4j9upjv.AppCatalog) {
      return _i4j9upjv.AppCatalog.fromJson(data) as T;
    }
    if (t == _it4z223c.AppException) {
      return _it4z223c.AppException.fromJson(data) as T;
    }
    if (t == _ickwrwud.AppResponse) {
      return _ickwrwud.AppResponse.fromJson(data) as T;
    }
    if (t == _iiuiw5y4.AppRole) {
      return _iiuiw5y4.AppRole.fromJson(data) as T;
    }
    if (t == _ipbph7nv.AppSetting) {
      return _ipbph7nv.AppSetting.fromJson(data) as T;
    }
    if (t == _i2j2xfrn.AppUser) {
      return _i2j2xfrn.AppUser.fromJson(data) as T;
    }
    if (t == _imcxii60.ChatEvent) {
      return _imcxii60.ChatEvent.fromJson(data) as T;
    }
    if (t == _ipm0qbk1.ChatEventKind) {
      return _ipm0qbk1.ChatEventKind.fromJson(data) as T;
    }
    if (t == _ivuncx2e.ChatMessage) {
      return _ivuncx2e.ChatMessage.fromJson(data) as T;
    }
    if (t == _iukc9k6v.ClassOption) {
      return _iukc9k6v.ClassOption.fromJson(data) as T;
    }
    if (t == _iolegqnm.MemberStatus) {
      return _iolegqnm.MemberStatus.fromJson(data) as T;
    }
    if (t == _iwpqxdug.MemberView) {
      return _iwpqxdug.MemberView.fromJson(data) as T;
    }
    if (t == _i9mycug0.MessageStatus) {
      return _i9mycug0.MessageStatus.fromJson(data) as T;
    }
    if (t == _iviomnvr.MessageType) {
      return _iviomnvr.MessageType.fromJson(data) as T;
    }
    if (t == _iw9ekuo3.ModerationAudit) {
      return _iw9ekuo3.ModerationAudit.fromJson(data) as T;
    }
    if (t == _ieflxecy.Room) {
      return _ieflxecy.Room.fromJson(data) as T;
    }
    if (t == _ii94tgib.RoomMember) {
      return _ii94tgib.RoomMember.fromJson(data) as T;
    }
    if (t == _i9yrvusu.RoomType) {
      return _i9yrvusu.RoomType.fromJson(data) as T;
    }
    if (t == _ivhokgt7.RoomView) {
      return _ivhokgt7.RoomView.fromJson(data) as T;
    }
    if (t == _i3iw49w5.StudentMessagePolicy) {
      return _i3iw49w5.StudentMessagePolicy.fromJson(data) as T;
    }
    if (t == _is.getType<_i4j9upjv.AppCatalog?>()) {
      return (data != null ? _i4j9upjv.AppCatalog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ickwrwud.AppResponse?>()) {
      return (data != null ? _ickwrwud.AppResponse.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiuiw5y4.AppRole?>()) {
      return (data != null ? _iiuiw5y4.AppRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipbph7nv.AppSetting?>()) {
      return (data != null ? _ipbph7nv.AppSetting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imcxii60.ChatEvent?>()) {
      return (data != null ? _imcxii60.ChatEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipm0qbk1.ChatEventKind?>()) {
      return (data != null ? _ipm0qbk1.ChatEventKind.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivuncx2e.ChatMessage?>()) {
      return (data != null ? _ivuncx2e.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iukc9k6v.ClassOption?>()) {
      return (data != null ? _iukc9k6v.ClassOption.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iolegqnm.MemberStatus?>()) {
      return (data != null ? _iolegqnm.MemberStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwpqxdug.MemberView?>()) {
      return (data != null ? _iwpqxdug.MemberView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9mycug0.MessageStatus?>()) {
      return (data != null ? _i9mycug0.MessageStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iviomnvr.MessageType?>()) {
      return (data != null ? _iviomnvr.MessageType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw9ekuo3.ModerationAudit?>()) {
      return (data != null ? _iw9ekuo3.ModerationAudit.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii94tgib.RoomMember?>()) {
      return (data != null ? _ii94tgib.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9yrvusu.RoomType?>()) {
      return (data != null ? _i9yrvusu.RoomType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivhokgt7.RoomView?>()) {
      return (data != null ? _ivhokgt7.RoomView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3iw49w5.StudentMessagePolicy?>()) {
      return (data != null
              ? _i3iw49w5.StudentMessagePolicy.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_iukc9k6v.ClassOption>) {
      return (data as List)
              .map((e) => deserialize<_iukc9k6v.ClassOption>(e))
              .toList()
          as T;
    }
    if (t == List<_iajidbxj.Room>) {
      return (data as List).map((e) => deserialize<_iajidbxj.Room>(e)).toList()
          as T;
    }
    if (t == List<_i7sa8lab.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_i7sa8lab.AppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_irrizl69.ModerationAudit>) {
      return (data as List)
              .map((e) => deserialize<_irrizl69.ModerationAudit>(e))
              .toList()
          as T;
    }
    if (t == List<_i4szgz7q.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_i4szgz7q.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_is.UuidValue>) {
      return (data as List).map((e) => deserialize<_is.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_i62luq5z.RoomView>) {
      return (data as List)
              .map((e) => deserialize<_i62luq5z.RoomView>(e))
              .toList()
          as T;
    }
    if (t == List<_ij0nq8gg.MemberView>) {
      return (data as List)
              .map((e) => deserialize<_ij0nq8gg.MemberView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i4j9upjv.AppCatalog => 'AppCatalog',
      _it4z223c.AppException => 'AppException',
      _ickwrwud.AppResponse => 'AppResponse',
      _iiuiw5y4.AppRole => 'AppRole',
      _ipbph7nv.AppSetting => 'AppSetting',
      _i2j2xfrn.AppUser => 'AppUser',
      _imcxii60.ChatEvent => 'ChatEvent',
      _ipm0qbk1.ChatEventKind => 'ChatEventKind',
      _ivuncx2e.ChatMessage => 'ChatMessage',
      _iukc9k6v.ClassOption => 'ClassOption',
      _iolegqnm.MemberStatus => 'MemberStatus',
      _iwpqxdug.MemberView => 'MemberView',
      _i9mycug0.MessageStatus => 'MessageStatus',
      _iviomnvr.MessageType => 'MessageType',
      _iw9ekuo3.ModerationAudit => 'ModerationAudit',
      _ieflxecy.Room => 'Room',
      _ii94tgib.RoomMember => 'RoomMember',
      _i9yrvusu.RoomType => 'RoomType',
      _ivhokgt7.RoomView => 'RoomView',
      _i3iw49w5.StudentMessagePolicy => 'StudentMessagePolicy',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('edu_chat.', '');
    }

    switch (data) {
      case _i4j9upjv.AppCatalog():
        return 'AppCatalog';
      case _it4z223c.AppException():
        return 'AppException';
      case _ickwrwud.AppResponse():
        return 'AppResponse';
      case _iiuiw5y4.AppRole():
        return 'AppRole';
      case _ipbph7nv.AppSetting():
        return 'AppSetting';
      case _i2j2xfrn.AppUser():
        return 'AppUser';
      case _imcxii60.ChatEvent():
        return 'ChatEvent';
      case _ipm0qbk1.ChatEventKind():
        return 'ChatEventKind';
      case _ivuncx2e.ChatMessage():
        return 'ChatMessage';
      case _iukc9k6v.ClassOption():
        return 'ClassOption';
      case _iolegqnm.MemberStatus():
        return 'MemberStatus';
      case _iwpqxdug.MemberView():
        return 'MemberView';
      case _i9mycug0.MessageStatus():
        return 'MessageStatus';
      case _iviomnvr.MessageType():
        return 'MessageType';
      case _iw9ekuo3.ModerationAudit():
        return 'ModerationAudit';
      case _ieflxecy.Room():
        return 'Room';
      case _ii94tgib.RoomMember():
        return 'RoomMember';
      case _i9yrvusu.RoomType():
        return 'RoomType';
      case _ivhokgt7.RoomView():
        return 'RoomView';
      case _i3iw49w5.StudentMessagePolicy():
        return 'StudentMessagePolicy';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppCatalog') {
      return deserialize<_i4j9upjv.AppCatalog>(data['data']);
    }
    if (dataClassName == 'AppException') {
      return deserialize<_it4z223c.AppException>(data['data']);
    }
    if (dataClassName == 'AppResponse') {
      return deserialize<_ickwrwud.AppResponse>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_iiuiw5y4.AppRole>(data['data']);
    }
    if (dataClassName == 'AppSetting') {
      return deserialize<_ipbph7nv.AppSetting>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2j2xfrn.AppUser>(data['data']);
    }
    if (dataClassName == 'ChatEvent') {
      return deserialize<_imcxii60.ChatEvent>(data['data']);
    }
    if (dataClassName == 'ChatEventKind') {
      return deserialize<_ipm0qbk1.ChatEventKind>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_ivuncx2e.ChatMessage>(data['data']);
    }
    if (dataClassName == 'ClassOption') {
      return deserialize<_iukc9k6v.ClassOption>(data['data']);
    }
    if (dataClassName == 'MemberStatus') {
      return deserialize<_iolegqnm.MemberStatus>(data['data']);
    }
    if (dataClassName == 'MemberView') {
      return deserialize<_iwpqxdug.MemberView>(data['data']);
    }
    if (dataClassName == 'MessageStatus') {
      return deserialize<_i9mycug0.MessageStatus>(data['data']);
    }
    if (dataClassName == 'MessageType') {
      return deserialize<_iviomnvr.MessageType>(data['data']);
    }
    if (dataClassName == 'ModerationAudit') {
      return deserialize<_iw9ekuo3.ModerationAudit>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ieflxecy.Room>(data['data']);
    }
    if (dataClassName == 'RoomMember') {
      return deserialize<_ii94tgib.RoomMember>(data['data']);
    }
    if (dataClassName == 'RoomType') {
      return deserialize<_i9yrvusu.RoomType>(data['data']);
    }
    if (dataClassName == 'RoomView') {
      return deserialize<_ivhokgt7.RoomView>(data['data']);
    }
    if (dataClassName == 'StudentMessagePolicy') {
      return deserialize<_i3iw49w5.StudentMessagePolicy>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('edu_chat', this);
    _iacs.Protocol().registerHostProtocol('edu_chat', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ipbph7nv.AppSetting:
        return _ipbph7nv.AppSetting.t;
      case _i2j2xfrn.AppUser:
        return _i2j2xfrn.AppUser.t;
      case _ivuncx2e.ChatMessage:
        return _ivuncx2e.ChatMessage.t;
      case _iw9ekuo3.ModerationAudit:
        return _iw9ekuo3.ModerationAudit.t;
      case _ieflxecy.Room:
        return _ieflxecy.Room.t;
      case _ii94tgib.RoomMember:
        return _ii94tgib.RoomMember.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'edu_chat';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
