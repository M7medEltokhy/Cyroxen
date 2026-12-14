part of 'mfa_cubit.dart';

@freezed
abstract class MfaState with _$MfaState {
  const factory MfaState({
    @Default(BaseState<AuthResult>.initial()) BaseState<AuthResult> verify,
    @Default(BaseState<MfaSetupInfo>.initial())
    BaseState<MfaSetupInfo> setupInfo,
    @Default(BaseState<AuthResult>.initial()) BaseState<AuthResult> complete,
  }) = _MfaState;
}
