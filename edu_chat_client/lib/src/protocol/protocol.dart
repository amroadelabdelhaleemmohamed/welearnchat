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
import 'package:edu_chat_client/src/protocol/app_user.dart' as _imhgtbuc;
import 'package:edu_chat_client/src/protocol/chat_message.dart' as _ijm9r7lj;
import 'package:edu_chat_client/src/protocol/member_view.dart' as _i64xvbyx;
import 'package:edu_chat_client/src/protocol/moderation_audit.dart'
    as _ip41fww3;
import 'package:edu_chat_client/src/protocol/room.dart' as _iun0uy36;
import 'package:edu_chat_client/src/protocol/room_view.dart' as _ik9tk059;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i4j9upjv.AppCatalog>,
          _isc.getType<_it4z223c.AppException>,
          _isc.getType<_ickwrwud.AppResponse>,
          _isc.getType<_iiuiw5y4.AppRole>,
          _isc.getType<_ipbph7nv.AppSetting>,
          _isc.getType<_i2j2xfrn.AppUser>,
          _isc.getType<_imcxii60.ChatEvent>,
          _isc.getType<_ipm0qbk1.ChatEventKind>,
          _isc.getType<_ivuncx2e.ChatMessage>,
          _isc.getType<_iukc9k6v.ClassOption>,
          _isc.getType<_iolegqnm.MemberStatus>,
          _isc.getType<_iwpqxdug.MemberView>,
          _isc.getType<_i9mycug0.MessageStatus>,
          _isc.getType<_iviomnvr.MessageType>,
          _isc.getType<_iw9ekuo3.ModerationAudit>,
          _isc.getType<_ieflxecy.Room>,
          _isc.getType<_ii94tgib.RoomMember>,
          _isc.getType<_i9yrvusu.RoomType>,
          _isc.getType<_ivhokgt7.RoomView>,
          _isc.getType<_i3iw49w5.StudentMessagePolicy>,
          _isc.getType<_i4j9upjv.AppCatalog?>,
          _isc.getType<_it4z223c.AppException?>,
          _isc.getType<_ickwrwud.AppResponse?>,
          _isc.getType<_iiuiw5y4.AppRole?>,
          _isc.getType<_ipbph7nv.AppSetting?>,
          _isc.getType<_i2j2xfrn.AppUser?>,
          _isc.getType<_imcxii60.ChatEvent?>,
          _isc.getType<_ipm0qbk1.ChatEventKind?>,
          _isc.getType<_ivuncx2e.ChatMessage?>,
          _isc.getType<_iukc9k6v.ClassOption?>,
          _isc.getType<_iolegqnm.MemberStatus?>,
          _isc.getType<_iwpqxdug.MemberView?>,
          _isc.getType<_i9mycug0.MessageStatus?>,
          _isc.getType<_iviomnvr.MessageType?>,
          _isc.getType<_iw9ekuo3.ModerationAudit?>,
          _isc.getType<_ieflxecy.Room?>,
          _isc.getType<_ii94tgib.RoomMember?>,
          _isc.getType<_i9yrvusu.RoomType?>,
          _isc.getType<_ivhokgt7.RoomView?>,
          _isc.getType<_i3iw49w5.StudentMessagePolicy?>,
          _isc.getType<List<_iukc9k6v.ClassOption>>,
          _isc.getType<List<_iun0uy36.Room>>,
          _isc.getType<List<_imhgtbuc.AppUser>>,
          _isc.getType<List<_ip41fww3.ModerationAudit>>,
          _isc.getType<List<_ijm9r7lj.ChatMessage>>,
          _isc.getType<List<_isc.UuidValue>>,
          _isc.getType<List<_ik9tk059.RoomView>>,
          _isc.getType<List<_i64xvbyx.MemberView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_i4j9upjv.AppCatalog?>()) {
      return (data != null ? _i4j9upjv.AppCatalog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ickwrwud.AppResponse?>()) {
      return (data != null ? _ickwrwud.AppResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiuiw5y4.AppRole?>()) {
      return (data != null ? _iiuiw5y4.AppRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipbph7nv.AppSetting?>()) {
      return (data != null ? _ipbph7nv.AppSetting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imcxii60.ChatEvent?>()) {
      return (data != null ? _imcxii60.ChatEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipm0qbk1.ChatEventKind?>()) {
      return (data != null ? _ipm0qbk1.ChatEventKind.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivuncx2e.ChatMessage?>()) {
      return (data != null ? _ivuncx2e.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iukc9k6v.ClassOption?>()) {
      return (data != null ? _iukc9k6v.ClassOption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iolegqnm.MemberStatus?>()) {
      return (data != null ? _iolegqnm.MemberStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwpqxdug.MemberView?>()) {
      return (data != null ? _iwpqxdug.MemberView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9mycug0.MessageStatus?>()) {
      return (data != null ? _i9mycug0.MessageStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iviomnvr.MessageType?>()) {
      return (data != null ? _iviomnvr.MessageType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw9ekuo3.ModerationAudit?>()) {
      return (data != null ? _iw9ekuo3.ModerationAudit.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii94tgib.RoomMember?>()) {
      return (data != null ? _ii94tgib.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9yrvusu.RoomType?>()) {
      return (data != null ? _i9yrvusu.RoomType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivhokgt7.RoomView?>()) {
      return (data != null ? _ivhokgt7.RoomView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3iw49w5.StudentMessagePolicy?>()) {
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
    if (t == List<_iun0uy36.Room>) {
      return (data as List).map((e) => deserialize<_iun0uy36.Room>(e)).toList()
          as T;
    }
    if (t == List<_imhgtbuc.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_imhgtbuc.AppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_ip41fww3.ModerationAudit>) {
      return (data as List)
              .map((e) => deserialize<_ip41fww3.ModerationAudit>(e))
              .toList()
          as T;
    }
    if (t == List<_ijm9r7lj.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ijm9r7lj.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_ik9tk059.RoomView>) {
      return (data as List)
              .map((e) => deserialize<_ik9tk059.RoomView>(e))
              .toList()
          as T;
    }
    if (t == List<_i64xvbyx.MemberView>) {
      return (data as List)
              .map((e) => deserialize<_i64xvbyx.MemberView>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('edu_chat', this);
    _iacc.Protocol().registerHostProtocol('edu_chat', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
