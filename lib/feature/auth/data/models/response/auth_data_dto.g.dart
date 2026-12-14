// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthDataDto _$AuthDataDtoFromJson(Map<String, dynamic> json) => _AuthDataDto(
  accessToken: json['accessToken'] as String?,
  accessTokenExpiresAt: json['accessTokenExpiresAt'] as String?,
  refreshToken: json['refreshToken'] as String?,
  user: json['user'] == null
      ? null
      : UserDto.fromJson(json['user'] as Map<String, dynamic>),
  mfaRequired: json['mfaRequired'] as bool?,
  mfaSetupRequired: json['mfaSetupRequired'] as bool?,
  mfaTicket: json['mfaTicket'] as String?,
  recoveryCodes: (json['recoveryCodes'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$AuthDataDtoToJson(_AuthDataDto instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'accessTokenExpiresAt': instance.accessTokenExpiresAt,
      'refreshToken': instance.refreshToken,
      'user': instance.user,
      'mfaRequired': instance.mfaRequired,
      'mfaSetupRequired': instance.mfaSetupRequired,
      'mfaTicket': instance.mfaTicket,
      'recoveryCodes': instance.recoveryCodes,
    };
