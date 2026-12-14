import 'auth_user.dart';

/// What a first-factor call can lead to.
sealed class AuthResult {
  const AuthResult();
}

/// Signed in. Tokens are already persisted by the repository.
/// [recoveryCodes] is non-empty only right after MFA enrollment (shown once).
final class AuthSuccess extends AuthResult {
  const AuthSuccess({required this.user, this.recoveryCodes = const []});

  final AuthUser user;
  final List<String> recoveryCodes;
}

/// MFA is on: ask for the TOTP/recovery code, then `verifyMfa(ticket, code)`.
final class AuthMfaRequired extends AuthResult {
  const AuthMfaRequired({required this.ticket, required this.user});

  final String ticket;
  final AuthUser user;
}

/// A super admin must enroll first: setup-info, then `completeMfaSetup`.
final class AuthMfaSetupRequired extends AuthResult {
  const AuthMfaSetupRequired({required this.ticket, required this.user});

  final String ticket;
  final AuthUser user;
}
