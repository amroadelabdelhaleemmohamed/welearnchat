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
import 'package:edu_chat_server/src/generated/app_role.dart' as _i6m2ql6p;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/account_endpoint.dart' as _iaho7ul5;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/catalog_endpoint.dart' as _i32f0vjp;
import '../endpoints/message_endpoint.dart' as _icdx1e8v;
import '../endpoints/moderation_endpoint.dart' as _inrg2i73;
import '../endpoints/room_endpoint.dart' as _io7erjyw;
import '../endpoints/stream_endpoint.dart' as _inn0y5ex;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'account': _iaho7ul5.AccountEndpoint()
        ..initialize(
          server,
          'account',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'catalog': _i32f0vjp.CatalogEndpoint()
        ..initialize(
          server,
          'catalog',
          null,
        ),
      'message': _icdx1e8v.MessageEndpoint()
        ..initialize(
          server,
          'message',
          null,
        ),
      'moderation': _inrg2i73.ModerationEndpoint()
        ..initialize(
          server,
          'moderation',
          null,
        ),
      'room': _io7erjyw.RoomEndpoint()
        ..initialize(
          server,
          'room',
          null,
        ),
      'stream': _inn0y5ex.StreamEndpoint()
        ..initialize(
          server,
          'stream',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['account'] = _is.EndpointConnector(
      name: 'account',
      endpoint: endpoints['account']!,
      methodConnectors: {
        'me': _is.MethodConnector(
          name: 'me',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint).me(
                session,
              ),
        ),
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'classRoomId': _is.ParameterDescription(
              name: 'classRoomId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'instituteName': _is.ParameterDescription(
              name: 'instituteName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'departmentName': _is.ParameterDescription(
              name: 'departmentName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'regionName': _is.ParameterDescription(
              name: 'regionName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'phoneNumber': _is.ParameterDescription(
              name: 'phoneNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _iaho7ul5.AccountEndpoint).register(
                    session,
                    params['email'],
                    params['password'],
                    params['fullName'],
                    params['classRoomId'],
                    params['instituteName'],
                    params['departmentName'],
                    params['regionName'],
                    params['phoneNumber'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'instituteName': _is.ParameterDescription(
              name: 'instituteName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'departmentName': _is.ParameterDescription(
              name: 'departmentName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'regionName': _is.ParameterDescription(
              name: 'regionName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'phoneNumber': _is.ParameterDescription(
              name: 'phoneNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .updateProfile(
                    session,
                    params['fullName'],
                    params['instituteName'],
                    params['departmentName'],
                    params['regionName'],
                    params['phoneNumber'],
                  ),
        ),
        'claimAdmin': _is.MethodConnector(
          name: 'claimAdmin',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .claimAdmin(session),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'setGlobalChatEnabled': _is.MethodConnector(
          name: 'setGlobalChatEnabled',
          params: {
            'enabled': _is.ParameterDescription(
              name: 'enabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .setGlobalChatEnabled(
                    session,
                    params['enabled'],
                  ),
        ),
        'globalChatEnabled': _is.MethodConnector(
          name: 'globalChatEnabled',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .globalChatEnabled(session),
        ),
        'setRoomOpen': _is.MethodConnector(
          name: 'setRoomOpen',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'isOpen': _is.ParameterDescription(
              name: 'isOpen',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).setRoomOpen(
                    session,
                    params['roomId'],
                    params['isOpen'],
                  ),
        ),
        'createRoom': _is.MethodConnector(
          name: 'createRoom',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'gradeLevel': _is.ParameterDescription(
              name: 'gradeLevel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contactPhone': _is.ParameterDescription(
              name: 'contactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).createRoom(
                    session,
                    params['name'],
                    params['gradeLevel'],
                    params['contactPhone'],
                  ),
        ),
        'assignTeacher': _is.MethodConnector(
          name: 'assignTeacher',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectName': _is.ParameterDescription(
              name: 'subjectName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).assignTeacher(
                    session,
                    params['roomId'],
                    params['email'],
                    params['subjectName'],
                  ),
        ),
        'setTeacherSubject': _is.MethodConnector(
          name: 'setTeacherSubject',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'subjectName': _is.ParameterDescription(
              name: 'subjectName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .setTeacherSubject(
                    session,
                    params['roomId'],
                    params['userId'],
                    params['subjectName'],
                  ),
        ),
        'assignSupervisor': _is.MethodConnector(
          name: 'assignSupervisor',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .assignSupervisor(
                    session,
                    params['roomId'],
                    params['email'],
                  ),
        ),
        'rooms': _is.MethodConnector(
          name: 'rooms',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).rooms(
                session,
              ),
        ),
        'users': _is.MethodConnector(
          name: 'users',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).users(
                session,
              ),
        ),
        'setUserRole': _is.MethodConnector(
          name: 'setUserRole',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i6m2ql6p.AppRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).setUserRole(
                    session,
                    params['email'],
                    params['role'],
                  ),
        ),
        'clearRoomMessages': _is.MethodConnector(
          name: 'clearRoomMessages',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'confirmation': _is.ParameterDescription(
              name: 'confirmation',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .clearRoomMessages(
                    session,
                    params['roomId'],
                    params['confirmation'],
                  ),
        ),
        'auditLog': _is.MethodConnector(
          name: 'auditLog',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).auditLog(
                    session,
                    params['roomId'],
                    params['limit'],
                  ),
        ),
      },
    );
    connectors['catalog'] = _is.EndpointConnector(
      name: 'catalog',
      endpoint: endpoints['catalog']!,
      methodConnectors: {
        'load': _is.MethodConnector(
          name: 'load',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['catalog'] as _i32f0vjp.CatalogEndpoint)
                  .load(session),
        ),
      },
    );
    connectors['message'] = _is.EndpointConnector(
      name: 'message',
      endpoint: endpoints['message']!,
      methodConnectors: {
        'send': _is.MethodConnector(
          name: 'send',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['message'] as _icdx1e8v.MessageEndpoint).send(
                    session,
                    params['roomId'],
                    params['content'],
                  ),
        ),
        'history': _is.MethodConnector(
          name: 'history',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'before': _is.ParameterDescription(
              name: 'before',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['message'] as _icdx1e8v.MessageEndpoint).history(
                    session,
                    params['roomId'],
                    params['before'],
                    params['limit'],
                  ),
        ),
        'markRead': _is.MethodConnector(
          name: 'markRead',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'readAt': _is.ParameterDescription(
              name: 'readAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['message'] as _icdx1e8v.MessageEndpoint).markRead(
                    session,
                    params['roomId'],
                    params['readAt'],
                  ),
        ),
        'deleteOwn': _is.MethodConnector(
          name: 'deleteOwn',
          params: {
            'messageId': _is.ParameterDescription(
              name: 'messageId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['message'] as _icdx1e8v.MessageEndpoint).deleteOwn(
                    session,
                    params['messageId'],
                  ),
        ),
      },
    );
    connectors['moderation'] = _is.EndpointConnector(
      name: 'moderation',
      endpoint: endpoints['moderation']!,
      methodConnectors: {
        'pending': _is.MethodConnector(
          name: 'pending',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .pending(
                        session,
                        params['roomId'],
                      ),
        ),
        'allowedStudentsToday': _is.MethodConnector(
          name: 'allowedStudentsToday',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .allowedStudentsToday(
                        session,
                        params['roomId'],
                      ),
        ),
        'setStudentMessagesVisible': _is.MethodConnector(
          name: 'setStudentMessagesVisible',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'studentId': _is.ParameterDescription(
              name: 'studentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'visible': _is.ParameterDescription(
              name: 'visible',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .setStudentMessagesVisible(
                        session,
                        params['roomId'],
                        params['studentId'],
                        params['visible'],
                      ),
        ),
        'approve': _is.MethodConnector(
          name: 'approve',
          params: {
            'messageId': _is.ParameterDescription(
              name: 'messageId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .approve(
                        session,
                        params['messageId'],
                      ),
        ),
        'hide': _is.MethodConnector(
          name: 'hide',
          params: {
            'messageId': _is.ParameterDescription(
              name: 'messageId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .hide(
                        session,
                        params['messageId'],
                        params['reason'],
                      ),
        ),
        'freeze': _is.MethodConnector(
          name: 'freeze',
          params: {
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .freeze(
                        session,
                        params['memberId'],
                      ),
        ),
        'unfreeze': _is.MethodConnector(
          name: 'unfreeze',
          params: {
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .unfreeze(
                        session,
                        params['memberId'],
                      ),
        ),
        'remove': _is.MethodConnector(
          name: 'remove',
          params: {
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .remove(
                        session,
                        params['memberId'],
                      ),
        ),
        'restore': _is.MethodConnector(
          name: 'restore',
          params: {
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .restore(
                        session,
                        params['memberId'],
                      ),
        ),
      },
    );
    connectors['room'] = _is.EndpointConnector(
      name: 'room',
      endpoint: endpoints['room']!,
      methodConnectors: {
        'myRooms': _is.MethodConnector(
          name: 'myRooms',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).myRooms(
                session,
              ),
        ),
        'joinByClass': _is.MethodConnector(
          name: 'joinByClass',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).joinByClass(
                    session,
                    params['roomId'],
                  ),
        ),
        'joinByCode': _is.MethodConnector(
          name: 'joinByCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).joinByCode(
                    session,
                    params['code'],
                  ),
        ),
        'rotateJoinCode': _is.MethodConnector(
          name: 'rotateJoinCode',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).rotateJoinCode(
                    session,
                    params['roomId'],
                  ),
        ),
        'roster': _is.MethodConnector(
          name: 'roster',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).roster(
                session,
                params['roomId'],
              ),
        ),
        'addMember': _is.MethodConnector(
          name: 'addMember',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).addMember(
                    session,
                    params['roomId'],
                    params['email'],
                  ),
        ),
        'searchMembers': _is.MethodConnector(
          name: 'searchMembers',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).searchMembers(
                    session,
                    params['roomId'],
                    params['query'],
                  ),
        ),
        'members': _is.MethodConnector(
          name: 'members',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).members(
                session,
                params['roomId'],
              ),
        ),
      },
    );
    connectors['stream'] = _is.EndpointConnector(
      name: 'stream',
      endpoint: endpoints['stream']!,
      methodConnectors: {
        'watchRoom': _is.MethodStreamConnector(
          name: 'watchRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['stream'] as _inn0y5ex.StreamEndpoint).watchRoom(
                session,
                params['roomId'],
              ),
        ),
        'watchModeration': _is.MethodStreamConnector(
          name: 'watchModeration',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['stream'] as _inn0y5ex.StreamEndpoint)
                  .watchModeration(
                    session,
                    params['roomId'],
                  ),
        ),
        'watchMe': _is.MethodStreamConnector(
          name: 'watchMe',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['stream'] as _inn0y5ex.StreamEndpoint).watchMe(
                session,
              ),
        ),
      },
    );
  }
}
