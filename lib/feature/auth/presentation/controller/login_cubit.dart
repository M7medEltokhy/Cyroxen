import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../src/core/api/api_error.dart';
import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/state/base_state.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/services/google_id_token_provider.dart';
import '../../domain/use_cases/login_with_google_use_case.dart';
import '../../domain/use_cases/login_with_password_use_case.dart';
import 'session_cubit.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(
    this._loginWithPassword,
    this._loginWithGoogle,
    this._googleIdToken,
    this._session,
  ) : super(const LoginState());

  final LoginWithPasswordUseCase _loginWithPassword;
  final LoginWithGoogleUseCase _loginWithGoogle;
  final GoogleIdTokenProvider _googleIdToken;
  final SessionCubit _session;

  Future<void> signIn({
    required String identifier,
    required String password,
  }) async {
    final id = identifier.trim();
    if (state.passwordLogin.isLoading || id.isEmpty || password.isEmpty) return;

    _emit(state.copyWith(passwordLogin: const BaseState.loading()));
    final result = await _loginWithPassword((
      identifier: id,
      password: password,
    ));
    _publish(result, (slot) => state.copyWith(passwordLogin: slot));
  }

  Future<void> signInWithGoogle() async {
    if (state.googleLogin.isLoading) return;

    _emit(state.copyWith(googleLogin: const BaseState.loading()));

    final String? idToken;
    try {
      idToken = await _googleIdToken.getIdToken();
    } catch (_) {
      _emit(
        state.copyWith(
          googleLogin: const BaseState.failure(
            ApiError(type: ApiErrorType.unknown, code: 'google_sign_in_failed'),
          ),
        ),
      );
      return;
    }
    if (idToken == null) {
      // The user closed the Google sheet. Not an error.
      _emit(state.copyWith(googleLogin: const BaseState.initial()));
      return;
    }

    final result = await _loginWithGoogle(idToken);
    _publish(result, (slot) => state.copyWith(googleLogin: slot));
  }

  void _publish(
    NetworkResult<AuthResult> result,
    LoginState Function(BaseState<AuthResult> slot) update,
  ) {
    if (isClosed) return;
    switch (result) {
      case NetworkSuccess<AuthResult>(:final data):
        // A completed sign-in moves the whole app; MFA branches are handed
        // to the screen through the state slot.
        if (data is AuthSuccess) _session.signedIn(data.user);
        _emit(update(BaseState.success(data)));
      case NetworkFailure<AuthResult>(:final error):
        _emit(update(BaseState.failure(error)));
    }
  }

  void _emit(LoginState next) {
    if (!isClosed) emit(next);
  }
}
