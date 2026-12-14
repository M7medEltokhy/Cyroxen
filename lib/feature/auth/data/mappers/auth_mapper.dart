import '../../../../src/core/session/auth_tokens.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/mfa_setup_info.dart';
import '../models/response/auth_data_dto.dart';
import '../models/response/mfa_setup_info_dto.dart';
import '../models/response/user_dto.dart';

extension UserDtoMapper on UserDto {
  AuthUser toEntity() {
    final rawLastLogin = lastLoginAt;
    return AuthUser(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      role: UserRole.parse(role),
      mfaEnabled: mfaEnabled,
      lastLoginAt: rawLastLogin == null
          ? null
          : DateTime.tryParse(rawLastLogin),
    );
  }
}

extension MfaSetupInfoDtoMapper on MfaSetupInfoDto {
  MfaSetupInfo toEntity() =>
      MfaSetupInfo(secret: secret, otpauthUri: otpauthUri);
}

extension AuthDataDtoMapper on AuthDataDto {
  /// Null unless the response carries a complete token pair.
  AuthTokens? toTokens() {
    final access = accessToken;
    final refresh = refreshToken;
    if (access == null || refresh == null) return null;
    return AuthTokens(
      accessToken: access,
      refreshToken: refresh,
      accessExpiresAt:
          DateTime.tryParse(accessTokenExpiresAt ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }
}
