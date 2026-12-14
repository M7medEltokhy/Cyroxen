import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/state/base_state.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/entities/mfa_setup_info.dart';
import '../../domain/use_cases/complete_mfa_setup_use_case.dart';
import '../../domain/use_cases/get_mfa_setup_info_use_case.dart';
import '../../domain/use_cases/verify_mfa_use_case.dart';
import 'session_cubit.dart';

part 'mfa_cubit.freezed.dart';
part 'mfa_state.dart';

/// Both MFA flows share one ticket: `getIt<MfaCubit>(param1: ticket)`.
@injectable
class MfaCubit extends Cubit<MfaState> {
  MfaCubit(
    @factoryParam this.ticket,
    this._verify,
    this._getSetupInfo,
    this._complete,
    this._session,
  ) : super(const MfaState());

  final String ticket;
  final VerifyMfaUseCase _verify;
  final GetMfaSetupInfoUseCase _getSetupInfo;
  final CompleteMfaSetupUseCase _complete;
  final SessionCubit _session;

  /// Sign-in with an existing authenticator (or a recovery code).
  Future<void> verify(String code) async {
    final trimmed = code.trim();
    if (state.verify.isLoading || trimmed.isEmpty) return;

    _emit(state.copyWith(verify: const BaseState.loading()));
    final result = await _verify((ticket: ticket, code: trimmed));
    if (isClosed) return;
    switch (result) {
      case NetworkSuccess<AuthResult>(:final data):
        if (data is AuthSuccess) _session.signedIn(data.user);
        _emit(state.copyWith(verify: BaseState.success(data)));
      case NetworkFailure<AuthResult>(:final error):
        _emit(state.copyWith(verify: BaseState.failure(error)));
    }
  }

  /// Forced enrollment, step 1: secret + otpauth URI for the QR code.
  Future<void> loadSetupInfo() async {
    if (state.setupInfo.isLoading) return;

    _emit(state.copyWith(setupInfo: const BaseState.loading()));
    final result = await _getSetupInfo(ticket);
    if (isClosed) return;
    switch (result) {
      case NetworkSuccess<MfaSetupInfo>(:final data):
        _emit(state.copyWith(setupInfo: BaseState.success(data)));
      case NetworkFailure<MfaSetupInfo>(:final error):
        _emit(state.copyWith(setupInfo: BaseState.failure(error)));
    }
  }

  /// Forced enrollment, step 2. Does NOT sign the app in yet: the recovery
  /// codes are shown once, so the screen calls [finishSetup] after the user
  /// has saved them.
  Future<void> completeSetup(String code) async {
    final trimmed = code.trim();
    if (state.complete.isLoading || trimmed.isEmpty) return;

    _emit(state.copyWith(complete: const BaseState.loading()));
    final result = await _complete((ticket: ticket, code: trimmed));
    if (isClosed) return;
    switch (result) {
      case NetworkSuccess<AuthResult>(:final data):
        _emit(state.copyWith(complete: BaseState.success(data)));
      case NetworkFailure<AuthResult>(:final error):
        _emit(state.copyWith(complete: BaseState.failure(error)));
    }
  }

  void finishSetup() {
    final complete = state.complete;
    if (complete case Success<AuthResult>(data: final AuthSuccess success)) {
      _session.signedIn(success.user);
    }
  }

  void _emit(MfaState next) {
    if (!isClosed) emit(next);
  }
}
