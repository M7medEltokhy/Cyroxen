// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String? ?? '',
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  role: json['role'] as String?,
  mfaEnabled: json['mfaEnabled'] as bool? ?? false,
  lastLoginAt: json['lastLoginAt'] as String?,
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'displayName': instance.displayName,
  'photoUrl': instance.photoUrl,
  'role': instance.role,
  'mfaEnabled': instance.mfaEnabled,
  'lastLoginAt': instance.lastLoginAt,
};
