abstract final class AuthEndpoints {
  static const google = '/api/auth/google';
  static const login = '/api/auth/login';
  static const refresh = '/api/auth/refresh';
  static const logout = '/api/auth/logout';
  // static const logoutAll = '/api/auth/logout/all';
  static const me = '/api/auth/me';
  static const forgotPassword = '/api/auth/forgot-password';
  static const mfaVerify = '/api/auth/mfa/verify';
  static const mfaSetupInfo = '/api/auth/mfa/setup-info';
  static const mfaComplete = '/api/auth/mfa/complete';
  // static const signalrTicket = '/api/auth/signalr-ticket';

  /// Calls whose credential is the body/ticket, not a bearer token.
  /// They never get an Authorization header and never trigger a refresh.
  static const _public = <String>{
    google,
    login,
    refresh,
    forgotPassword,
    mfaVerify,
    mfaSetupInfo,
    mfaComplete,
  };

  static bool isPublic(String path) => _public.any(path.endsWith);
}
