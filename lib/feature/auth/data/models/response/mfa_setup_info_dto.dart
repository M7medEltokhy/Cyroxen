import 'package:freezed_annotation/freezed_annotation.dart';

part 'mfa_setup_info_dto.freezed.dart';
part 'mfa_setup_info_dto.g.dart';

@freezed
abstract class MfaSetupInfoDto with _$MfaSetupInfoDto {
  const factory MfaSetupInfoDto({
    required String secret,
    required String otpauthUri,
  }) = _MfaSetupInfoDto;

  factory MfaSetupInfoDto.fromJson(Map<String, dynamic> json) =>
      _$MfaSetupInfoDtoFromJson(json);
}
