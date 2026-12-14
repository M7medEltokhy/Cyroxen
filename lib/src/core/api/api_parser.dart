import 'dart:io';

import 'package:dio/dio.dart';

import 'api_error.dart';

abstract final class ApiParser {
  static ApiError mapError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiError(type: ApiErrorType.timeout);
      case DioExceptionType.connectionError:
        return const ApiError(type: ApiErrorType.noConnection);
      case DioExceptionType.cancel:
        return const ApiError(type: ApiErrorType.cancelled);
      case DioExceptionType.badCertificate:
        return const ApiError(
          type: ApiErrorType.unknown,
          code: 'bad_certificate',
        );
      case DioExceptionType.badResponse:
        return fromResponse(e.response);
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return const ApiError(type: ApiErrorType.noConnection);
        }
        return const ApiError(type: ApiErrorType.unknown);
    }
  }

  /// Handles the three error shapes the backend can produce:
  /// envelope `{ success, message, code }`, raw `{ error }`, or an empty body.
  static ApiError fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final body = response?.data;

    String? message;
    String? code;
    if (body is Map) {
      final rawMessage = body['message'] ?? body['error'];
      message = rawMessage is String ? rawMessage : null;
      final rawCode = body['code'];
      code = rawCode is String ? rawCode : null;
    }

    final type = switch (status) {
      401 => ApiErrorType.unauthorized,
      403 => ApiErrorType.forbidden,
      404 => ApiErrorType.notFound,
      400 || 422 => ApiErrorType.validation,
      final s? when s >= 500 => ApiErrorType.server,
      _ => ApiErrorType.unknown,
    };

    return ApiError(
      type: type,
      message: message,
      code: code,
      statusCode: status,
    );
  }
}
