import 'package:injectable/injectable.dart';

import '../../../../src/core/api/api_error.dart';
import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/api/result_extensions.dart';
import '../../../../src/core/session/token_storage.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/mfa_setup_info.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_api_service.dart';
import '../mappers/auth_mapper.dart';
import '../models/request/auth_requests.dart';
import '../models/response/auth_data_dto.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._api, this._tokens);

  final AuthApiService _api;
  final TokenStorage _tokens;

  static const _invalidResponse = ApiError(
    type: ApiErrorType.unknown,
    code: 'invalid_response',
  );
  static const _storageError = ApiError(
    type: ApiErrorType.unknown,
    code: 'storage_error',
  );

  @override
  Future<NetworkResult<AuthResult>> loginWithPassword({
    required String identifier,
    required String password,
  }) async {
    final isEmail = identifier.contains('@');
    final request = LoginRequest(
      password: password,
      email: isEmail ? identifier : null,
      username: isEmail ? null : identifier,
    );
    return _toAuthResult(await _api.login(request: request).asResult);
  }

  @override
  Future<NetworkResult<AuthResult>> loginWithGoogle(String idToken) async =>
      _toAuthResult(
        await _api
            .google(request: GoogleLoginRequest(idToken: idToken))
            .asResult,
      );

  @override
  Future<NetworkResult<AuthResult>> verifyMfa({
    required String ticket,
    required String code,
  }) async => _toAuthResult(
    await _api
        .mfaVerify(
          request: MfaCodeRequest(ticket: ticket, code: code),
        )
        .asResult,
  );

  @override
  Future<NetworkResult<MfaSetupInfo>> getMfaSetupInfo(String ticket) async =>
      (await _api
              .mfaSetupInfo(request: MfaTicketRequest(ticket: ticket))
              .asResult)
          .map((dto) => dto.toEntity());

  @override
  Future<NetworkResult<AuthResult>> completeMfaSetup({
    required String ticket,
    required String code,
  }) async => _toAuthResult(
    await _api
        .mfaComplete(
          request: MfaCodeRequest(ticket: ticket, code: code),
        )
        .asResult,
  );

  @override
  Future<NetworkResult<void>> forgotPassword(String email) => _api
      .forgotPassword(request: ForgotPasswordRequest(email: email.trim()))
      .asEmptyResult;

  @override
  Future<NetworkResult<AuthUser>> getCurrentUser() async =>
      (await _api.me().asResult).map((dto) => dto.toEntity());

  @override
  Future<bool> hasStoredSession() async => (await _tokens.read()) != null;

  @override
  Future<void> logout() async {
    final tokens = await _tokens.read();
    if (tokens != null) {
      await _api
          .logout(request: LogoutRequest(refreshToken: tokens.refreshToken))
          .asEmptyResult;
    }
    await _tokens.clear();
  }

  /// Turns the raw first-factor payload into a domain result and persists the
  /// tokens when (and only when) the payload is a completed sign-in.
  Future<NetworkResult<AuthResult>> _toAuthResult(
    NetworkResult<AuthDataDto> result,
  ) async {
    switch (result) {
      case NetworkFailure<AuthDataDto>(:final error):
        return NetworkFailure<AuthResult>(error);
      case NetworkSuccess<AuthDataDto>(:final data):
        final user = data.user?.toEntity();
        if (user == null) return const NetworkFailure(_invalidResponse);

        final ticket = data.mfaTicket;
        if (data.mfaRequired == true && ticket != null) {
          return NetworkSuccess<AuthResult>(
            AuthMfaRequired(ticket: ticket, user: user),
          );
        }
        if (data.mfaSetupRequired == true && ticket != null) {
          return NetworkSuccess<AuthResult>(
            AuthMfaSetupRequired(ticket: ticket, user: user),
          );
        }

        final tokens = data.toTokens();
        if (tokens == null) return const NetworkFailure(_invalidResponse);
        try {
          await _tokens.save(tokens);
        } catch (_) {
          return const NetworkFailure(_storageError);
        }
        return NetworkSuccess<AuthResult>(
          AuthSuccess(
            user: user,
            recoveryCodes: data.recoveryCodes ?? const [],
          ),
        );
    }
  }
}
