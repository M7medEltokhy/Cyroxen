import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../feature/auth/data/data_sources/auth_api_service.dart';
import '../../../feature/home/data/data_sources/mobile_api_service.dart';
import '../../config/app_config.dart';
import '../api/interceptors/auth_interceptor.dart';
import '../api/interceptors/logging_interceptor.dart';
import '../api/interceptors/refresh_token_interceptor.dart';
import '../session/session_expired_notifier.dart';
import '../session/token_storage.dart';

@module
abstract class NetworkModule {
  /// No auth interceptors. Used for `/refresh` only.
  @Named('baseDio')
  @lazySingleton
  Dio baseDio(AppConfig config) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
        headers: const {'Accept': 'application/json'},
      ),
    );
    if (kDebugMode) dio.interceptors.add(LoggingInterceptor());
    return dio;
  }

  /// Order matters: attach token, then handle 401, then log.
  @lazySingleton
  Dio dio(
    @Named('baseDio') Dio baseDio,
    TokenStorage tokens,
    SessionExpiredNotifier expired,
  ) {
    final dio = Dio(baseDio.options.copyWith());
    dio.interceptors.addAll([
      AuthInterceptor(tokens),
      RefreshTokenInterceptor(
        dio: dio,
        refreshDio: baseDio,
        tokens: tokens,
        onExpired: expired,
      ),
      if (kDebugMode) LoggingInterceptor(),
    ]);
    return dio;
  }

  @lazySingleton
  AuthApiService authApiService(Dio dio) => AuthApiService(dio);

  /// Dio for the Mobile API (`/api/mobile/*`). Carries the stored bearer
  /// token but never triggers the /api/auth/refresh flow — the mobile
  /// backend uses stateless demo tokens and its 401s mean bad credentials,
  /// not an expired session.
  @Named('mobileDio')
  @lazySingleton
  Dio mobileDio(@Named('baseDio') Dio baseDio, TokenStorage tokens) {
    final dio = Dio(baseDio.options.copyWith());
    dio.interceptors.addAll([
      AuthInterceptor(tokens),
      if (kDebugMode) LoggingInterceptor(),
    ]);
    return dio;
  }

  @lazySingleton
  MobileApiService mobileApiService(
    @Named('mobileDio') Dio dio,
  ) => MobileApiService(dio);
}
