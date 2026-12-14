import 'auth_user.dart';
import '../../../../src/core/api/api_error.dart';

sealed class RestoreResult {
  const RestoreResult();
}

/// Nothing stored: show login.
final class NoSession extends RestoreResult {
  const NoSession();
}

final class SessionRestored extends RestoreResult {
  const SessionRestored(this.user);
  final AuthUser user;
}

/// The server rejected the stored session (refresh failed): show login.
final class SessionRejected extends RestoreResult {
  const SessionRejected();
}

/// Could not reach the server. The session is kept; offer a retry.
final class SessionUnavailable extends RestoreResult {
  const SessionUnavailable(this.error);
  final ApiError error;
}
