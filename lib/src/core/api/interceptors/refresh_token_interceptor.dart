import 'package:dio/dio.dart';

import '../../session/auth_tokens.dart';
import '../../session/session_expired_notifier.dart';
import '../../session/token_storage.dart';
import '../endpoints/auth_endpoints.dart';

enum _Outcome { refreshed, rejected, transientFailure }

typedef _RefreshResult = ({_Outcome outcome, AuthTokens? tokens});

/// On 401 it refreshes the token pair once and retries the request once.
///
/// Why this shape:
/// - Refresh tokens rotate on every use, and reusing an old one revokes the
///   whole token family. Two concurrent refreshes must never happen, so this is
///   a [QueuedInterceptor]: 401s are handled one at a time.
/// - A queued request that failed with the *old* access token does not refresh
///   again; it just retries with the token the previous one already obtained.
/// - Only a rejected refresh (400/401/403) ends the session. A network failure
///   keeps the session so the user is not signed out for being offline.
class RefreshTokenInterceptor extends QueuedInterceptor {
  RefreshTokenInterceptor({
    required Dio dio,
    required Dio refreshDio,
    required TokenStorage tokens,
    required SessionExpiredNotifier onExpired,
  }) : _dio = dio,
       _refreshDio = refreshDio,
       _tokens = tokens,
       _onExpired = onExpired;

  /// Used to retry the original request.
  final Dio _dio;

  /// A Dio without auth/refresh interceptors, used only for `/refresh`.
  final Dio _refreshDio;
  final TokenStorage _tokens;
  final SessionExpiredNotifier _onExpired;

  static const _retriedKey = 'auth_retried';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final isCandidate =
        err.response?.statusCode == 401 &&
        !AuthEndpoints.isPublic(request.path) &&
        request.extra[_retriedKey] != true;
    if (!isCandidate) return handler.next(err);

    var tokens = await _tokens.read();
    if (tokens == null) return handler.next(err);

    final sentWith = request.headers['Authorization'];
    if (sentWith == 'Bearer ${tokens.accessToken}') {
      // This request used the current (rejected) access token: refresh.
      final result = await _refresh(tokens.refreshToken);
      switch (result.outcome) {
        case _Outcome.refreshed:
          tokens = result.tokens!;
        case _Outcome.rejected:
          await _tokens.clear();
          _onExpired.notify();
          return handler.next(err);
        case _Outcome.transientFailure:
          return handler.next(err);
      }
    }
    // Otherwise a queued sibling already refreshed: just retry.

    try {
      request.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
      request.extra[_retriedKey] = true;
      final response = await _dio.fetch<dynamic>(request);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<_RefreshResult> _refresh(String refreshToken) async {
    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        AuthEndpoints.refresh,
        data: {'refreshToken': refreshToken},
      );
      final data = response.data?['data'];
      if (data is! Map<String, dynamic>) {
        return (outcome: _Outcome.rejected, tokens: null);
      }
      final access = data['accessToken'];
      final refresh = data['refreshToken'];
      if (access is! String || refresh is! String) {
        return (outcome: _Outcome.rejected, tokens: null);
      }
      final tokens = AuthTokens(
        accessToken: access,
        refreshToken: refresh,
        accessExpiresAt:
            DateTime.tryParse('${data['accessTokenExpiresAt']}') ??
            DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
      await _tokens.save(tokens);
      return (outcome: _Outcome.refreshed, tokens: tokens);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final isRejected = status == 400 || status == 401 || status == 403;
      return (
        outcome: isRejected ? _Outcome.rejected : _Outcome.transientFailure,
        tokens: null,
      );
    }
  }
}
