// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    _LoginRequest(
      password: json['password'] as String,
      email: json['email'] as String?,
      username: json['username'] as String?,
    );

Map<String, dynamic> _$LoginRequestToJson(_LoginRequest instance) =>
    <String, dynamic>{
      'password': instance.password,
      'email': ?instance.email,
      'username': ?instance.username,
    };

_GoogleLoginRequest _$GoogleLoginRequestFromJson(Map<String, dynamic> json) =>
    _GoogleLoginRequest(idToken: json['idToken'] as String);

Map<String, dynamic> _$GoogleLoginRequestToJson(_GoogleLoginRequest instance) =>
    <String, dynamic>{'idToken': instance.idToken};

_LogoutRequest _$LogoutRequestFromJson(Map<String, dynamic> json) =>
    _LogoutRequest(refreshToken: json['refreshToken'] as String);

Map<String, dynamic> _$LogoutRequestToJson(_LogoutRequest instance) =>
    <String, dynamic>{'refreshToken': instance.refreshToken};

_MfaCodeRequest _$MfaCodeRequestFromJson(Map<String, dynamic> json) =>
    _MfaCodeRequest(
      ticket: json['ticket'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$MfaCodeRequestToJson(_MfaCodeRequest instance) =>
    <String, dynamic>{'ticket': instance.ticket, 'code': instance.code};

_MfaTicketRequest _$MfaTicketRequestFromJson(Map<String, dynamic> json) =>
    _MfaTicketRequest(ticket: json['ticket'] as String);

Map<String, dynamic> _$MfaTicketRequestToJson(_MfaTicketRequest instance) =>
    <String, dynamic>{'ticket': instance.ticket};

_ForgotPasswordRequest _$ForgotPasswordRequestFromJson(
  Map<String, dynamic> json,
) => _ForgotPasswordRequest(email: json['email'] as String);

Map<String, dynamic> _$ForgotPasswordRequestToJson(
  _ForgotPasswordRequest instance,
) => <String, dynamic>{'email': instance.email};
