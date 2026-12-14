// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mfa_setup_info_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MfaSetupInfoDto _$MfaSetupInfoDtoFromJson(Map<String, dynamic> json) =>
    _MfaSetupInfoDto(
      secret: json['secret'] as String,
      otpauthUri: json['otpauthUri'] as String,
    );

Map<String, dynamic> _$MfaSetupInfoDtoToJson(_MfaSetupInfoDto instance) =>
    <String, dynamic>{
      'secret': instance.secret,
      'otpauthUri': instance.otpauthUri,
    };
