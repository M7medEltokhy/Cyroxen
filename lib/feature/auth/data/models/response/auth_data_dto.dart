import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_dto.dart';

part 'auth_data_dto.freezed.dart';
part 'auth_data_dto.g.dart';

/// One DTO for every first-factor response. Exactly one shape is populated:
/// token pair, `mfaRequired` + ticket, or `mfaSetupRequired` + ticket.
@freezed
abstract class AuthDataDto with _$AuthDataDto {
  const factory AuthDataDto({
    String? accessToken,
    String? accessTokenExpiresAt,
    String? refreshToken,
    UserDto? user,
    bool? mfaRequired,
    bool? mfaSetupRequired,
    String? mfaTicket,
    List<String>? recoveryCodes,
  }) = _AuthDataDto;

  factory AuthDataDto.fromJson(Map<String, dynamic> json) =>
      _$AuthDataDtoFromJson(json);
}
