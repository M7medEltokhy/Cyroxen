import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../src/core/api/api_error.dart';
import '../../../../src/core/session/session_expired_notifier.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/restore_result.dart';
import '../../domain/use_cases/logout_use_case.dart';
import '../../domain/use_cases/restore_session_use_case.dart';

part 'session_cubit.freezed.dart';
part 'session_state.dart';

/// App-wide session. Lives in the auth feature because it holds an
/// [AuthUser]; the core only exposes [SessionExpiredNotifier].
@lazySingleton
class SessionCubit extends Cubit<SessionState> {
  SessionCubit(
    this._restoreSession,
    this._logout,
    SessionExpiredNotifier expired,
  ) : super(const SessionState.unknown()) {
    _expiredSub = expired.stream.listen((_) => _onExpired());
  }

  final RestoreSessionUseCase _restoreSession;
  final LogoutUseCase _logout;
  late final StreamSubscription<void> _expiredSub;

  /// Minimum time the splash reveal stays on screen. Without this, a fast
  /// restore makes the animated splash a single-frame flash.
  static const _minSplashTime = Duration(milliseconds: 1300);

  Future<void> restore() async {
    final stopwatch = Stopwatch()..start();
    final result = await _restoreSession(const NoParams());
    final remaining = _minSplashTime - stopwatch.elapsed;
    if (remaining > Duration.zero) {
      await Future<void>.delayed(remaining);
    }
    switch (result) {
      case SessionRestored(:final user):
        emit(SessionState.authenticated(user));
      case NoSession() || SessionRejected():
        emit(const SessionState.unauthenticated());
      case SessionUnavailable(:final error):
        emit(SessionState.restoreFailed(error));
    }
  }

  void signedIn(AuthUser user) => emit(SessionState.authenticated(user));

  Future<void> signOut() async {
    await _logout(const NoParams());
    emit(const SessionState.unauthenticated());
  }

  void _onExpired() {
    if (state is! SessionUnauthenticated) {
      emit(const SessionState.unauthenticated());
    }
  }

  @override
  Future<void> close() {
    unawaited(_expiredSub.cancel());
    return super.close();
  }
}
