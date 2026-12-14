import 'api_error.dart';

/// Result of a remote call. Subtypes are prefixed on purpose so they never
/// clash with `Success`/`Failure` of `BaseState`.
sealed class NetworkResult<T> {
  const NetworkResult();

  R when<R>({
    required R Function(T data) success,
    required R Function(ApiError error) failure,
  }) => switch (this) {
    NetworkSuccess<T>(:final data) => success(data),
    NetworkFailure<T>(:final error) => failure(error),
  };

  NetworkResult<R> map<R>(R Function(T data) transform) => switch (this) {
    NetworkSuccess<T>(:final data) => NetworkSuccess<R>(transform(data)),
    NetworkFailure<T>(:final error) => NetworkFailure<R>(error),
  };
}

final class NetworkSuccess<T> extends NetworkResult<T> {
  const NetworkSuccess(this.data);
  final T data;
}

final class NetworkFailure<T> extends NetworkResult<T> {
  const NetworkFailure(this.error);
  final ApiError error;
}
