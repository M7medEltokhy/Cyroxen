import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../src/core/session/auth_tokens.dart';
import '../../../../src/core/session/token_storage.dart';
import '../../../home/data/data_sources/mobile_api_service.dart';
import '../../../home/data/models/mobile_dtos.dart';
import '../../domain/entities/auth_user.dart';

/// Outcome of a mobile sign-in attempt against `POST /api/mobile/auth/login`.
sealed class MobileLoginResult {
  const MobileLoginResult();
}

final class MobileLoginSuccess extends MobileLoginResult {
  const MobileLoginSuccess(this.user);
  final AuthUser user;
}

/// The backend answered 401: wrong username/password.
final class MobileLoginRejected extends MobileLoginResult {
  const MobileLoginRejected();
}

/// The backend could not be reached — it is not hosted yet, or the device
/// is offline.
final class MobileLoginUnreachable extends MobileLoginResult {
  const MobileLoginUnreachable();
}

/// Signs an analyst in through the Mobile API and stores the returned
/// demo token for later requests. The token replaces no refresh flow —
/// the mobile backend issues a stateless 64-hex token with no expiry.
@lazySingleton
class MobileLoginService {
  MobileLoginService(this._api, this._tokens);

  final MobileApiService _api;
  final TokenStorage _tokens;

  Future<MobileLoginResult> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _api.login(
        request: MobileLoginRequest(username: username, password: password),
      );
      await _tokens.save(
        AuthTokens(
          accessToken: response.token,
          refreshToken: response.token,
          // The demo token does not expire; a long window keeps any
          // expiry-based logic out of the way.
          accessExpiresAt: DateTime.now().toUtc().add(
            const Duration(days: 365),
          ),
        ),
      );
      return MobileLoginSuccess(
        AuthUser(
          id: 1,
          email: '${response.username}@cyroxen.mobile',
          displayName: response.username,
          role: UserRole.analyst,
          mfaEnabled: false,
        ),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return const MobileLoginRejected();
      return const MobileLoginUnreachable();
    } catch (_) {
      return const MobileLoginUnreachable();
    }
  }
}
