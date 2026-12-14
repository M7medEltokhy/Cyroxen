import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'api_error.dart';
import 'api_parser.dart';
import 'network_result.dart';
import 'remote_response.dart';

/// Only repositories call these. No try/catch above the repository.
extension EnvelopeResult<T> on Future<HttpResponse<RemoteResponse<T>>> {
  /// Success requires `success == true` and a non-null `data`.
  Future<NetworkResult<T>> get asResult async {
    try {
      final response = await this;
      final body = response.data;
      final data = body.data;
      if (body.success && data != null) return NetworkSuccess<T>(data);
      return NetworkFailure<T>(_envelopeError(body, response.response));
    } on DioException catch (e) {
      return NetworkFailure<T>(ApiParser.mapError(e));
    } catch (_) {
      return NetworkFailure<T>(_unexpected);
    }
  }

  /// For endpoints whose success carries no payload (`data: null`).
  Future<NetworkResult<void>> get asEmptyResult async {
    try {
      final response = await this;
      final body = response.data;
      if (body.success) return const NetworkSuccess<void>(null);
      return NetworkFailure<void>(_envelopeError(body, response.response));
    } on DioException catch (e) {
      return NetworkFailure<void>(ApiParser.mapError(e));
    } catch (_) {
      return const NetworkFailure<void>(_unexpected);
    }
  }
}

const _unexpected = ApiError(type: ApiErrorType.unknown, code: 'unexpected');

ApiError _envelopeError(RemoteResponse<Object?> body, Response<dynamic> raw) =>
    ApiError(
      type: ApiErrorType.unknown,
      message: body.message,
      code: body.code,
      statusCode: raw.statusCode,
    );
