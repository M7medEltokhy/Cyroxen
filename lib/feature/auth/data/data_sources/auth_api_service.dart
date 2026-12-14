import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../src/core/api/endpoints/auth_endpoints.dart';
import '../../../../src/core/api/remote_response.dart';
import '../models/request/auth_requests.dart';
import '../models/response/auth_data_dto.dart';
import '../models/response/mfa_setup_info_dto.dart';
import '../models/response/user_dto.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String baseUrl}) = _AuthApiService;

  @POST(AuthEndpoints.login)
  Future<HttpResponse<RemoteResponse<AuthDataDto>>> login({
    @Body() required LoginRequest request,
  });

  @POST(AuthEndpoints.google)
  Future<HttpResponse<RemoteResponse<AuthDataDto>>> google({
    @Body() required GoogleLoginRequest request,
  });

  @POST(AuthEndpoints.mfaVerify)
  Future<HttpResponse<RemoteResponse<AuthDataDto>>> mfaVerify({
    @Body() required MfaCodeRequest request,
  });

  @POST(AuthEndpoints.mfaSetupInfo)
  Future<HttpResponse<RemoteResponse<MfaSetupInfoDto>>> mfaSetupInfo({
    @Body() required MfaTicketRequest request,
  });

  @POST(AuthEndpoints.mfaComplete)
  Future<HttpResponse<RemoteResponse<AuthDataDto>>> mfaComplete({
    @Body() required MfaCodeRequest request,
  });

  @POST(AuthEndpoints.forgotPassword)
  Future<HttpResponse<RemoteResponse<dynamic>>> forgotPassword({
    @Body() required ForgotPasswordRequest request,
  });

  @GET(AuthEndpoints.me)
  Future<HttpResponse<RemoteResponse<UserDto>>> me();

  @POST(AuthEndpoints.logout)
  Future<HttpResponse<RemoteResponse<dynamic>>> logout({
    @Body() required LogoutRequest request,
  });
}
