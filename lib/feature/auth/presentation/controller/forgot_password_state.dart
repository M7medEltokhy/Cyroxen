part of 'forgot_password_cubit.dart';

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    @Default(BaseState<void>.initial()) BaseState<void> request,
  }) = _ForgotPasswordState;
}
