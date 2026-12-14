import '../../../../src/core/api/network_result.dart';
import '../entities/auth_result.dart';
import '../entities/auth_user.dart';
import '../entities/mfa_setup_info.dart';

abstract interface class AuthRepository {
  /// [identifier] is an email, or a legacy username when it has no `@`.
  Future<NetworkResult<AuthResult>> loginWithPassword({
    required String identifier,
    required String password,
  });

  Future<NetworkResult<AuthResult>> loginWithGoogle(String idToken);

  Future<NetworkResult<AuthResult>> verifyMfa({
    required String ticket,
    required String code,
  });

  Future<NetworkResult<MfaSetupInfo>> getMfaSetupInfo(String ticket);

  Future<NetworkResult<AuthResult>> completeMfaSetup({
    required String ticket,
    required String code,
  });

  Future<NetworkResult<void>> forgotPassword(String email);

  Future<NetworkResult<AuthUser>> getCurrentUser();

  Future<bool> hasStoredSession();

  /// Best effort on the server, always clears the local session.
  Future<void> logout();
}
