import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Logs method, path and status only. Headers and bodies are never logged:
/// they carry passwords, tokens and MFA codes.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('--> ${options.method} ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    debugPrint('<-- ${response.statusCode} ${response.requestOptions.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final what = err.response?.statusCode ?? err.type.name;
    debugPrint('<-- ERROR $what ${err.requestOptions.path}');
    handler.next(err);
  }
}
