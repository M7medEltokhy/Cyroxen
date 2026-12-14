part of 'session_cubit.dart';

@freezed
sealed class SessionState with _$SessionState {
  /// App just started; the splash screen is restoring the session.
  const factory SessionState.unknown() = SessionUnknown;

  const factory SessionState.authenticated(AuthUser user) =
      SessionAuthenticated;

  const factory SessionState.unauthenticated() = SessionUnauthenticated;

  /// The server was unreachable at startup. The session is kept.
  const factory SessionState.restoreFailed(ApiError error) =
      SessionRestoreFailed;
}
