import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_requests.freezed.dart';
part 'auth_requests.g.dart';

// Request DTOs share one file: each is a few fields, and the generator emits
// one pair of files per source file.

@freezed
abstract class LoginRequest with _$LoginRequest {
  // Freezed reads this constructor annotation for the generated JSON code.
  // The analyzer rule does not recognize that Freezed supports this target.
  // ignore: invalid_annotation_target
  @JsonSerializable(includeIfNull: false)
  const factory LoginRequest({
    required String password,
    String? email,
    String? username,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
abstract class GoogleLoginRequest with _$GoogleLoginRequest {
  const factory GoogleLoginRequest({required String idToken}) =
      _GoogleLoginRequest;

  factory GoogleLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$GoogleLoginRequestFromJson(json);
}

@freezed
abstract class LogoutRequest with _$LogoutRequest {
  const factory LogoutRequest({required String refreshToken}) = _LogoutRequest;

  factory LogoutRequest.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestFromJson(json);
}

@freezed
abstract class MfaCodeRequest with _$MfaCodeRequest {
  const factory MfaCodeRequest({required String ticket, required String code}) =
      _MfaCodeRequest;

  factory MfaCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$MfaCodeRequestFromJson(json);
}

@freezed
abstract class MfaTicketRequest with _$MfaTicketRequest {
  const factory MfaTicketRequest({required String ticket}) = _MfaTicketRequest;

  factory MfaTicketRequest.fromJson(Map<String, dynamic> json) =>
      _$MfaTicketRequestFromJson(json);
}

@freezed
abstract class ForgotPasswordRequest with _$ForgotPasswordRequest {
  const factory ForgotPasswordRequest({required String email}) =
      _ForgotPasswordRequest;

  factory ForgotPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestFromJson(json);
}
