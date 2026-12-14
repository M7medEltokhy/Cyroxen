import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/state/base_state.dart';
import '../../domain/use_cases/forgot_password_use_case.dart';

part 'forgot_password_cubit.freezed.dart';
part 'forgot_password_state.dart';

@injectable
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._forgotPassword)
    : super(const ForgotPasswordState());

  final ForgotPasswordUseCase _forgotPassword;

  /// The server answers the same way whether or not the account exists, and
  /// the reset itself happens on the web console from the emailed link.
  Future<void> submit(String email) async {
    final trimmed = email.trim();
    if (state.request.isLoading || trimmed.isEmpty) return;

    emit(state.copyWith(request: const BaseState.loading()));
    final result = await _forgotPassword(trimmed);
    if (isClosed) return;
    switch (result) {
      case NetworkSuccess<void>():
        emit(state.copyWith(request: const BaseState.success(null)));
      case NetworkFailure<void>(:final error):
        emit(state.copyWith(request: BaseState.failure(error)));
    }
  }
}
