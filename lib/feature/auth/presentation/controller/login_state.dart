part of 'login_cubit.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(BaseState<AuthResult>.initial())
    BaseState<AuthResult> passwordLogin,
    @Default(BaseState<AuthResult>.initial()) BaseState<AuthResult> googleLogin,
  }) = _LoginState;
}
