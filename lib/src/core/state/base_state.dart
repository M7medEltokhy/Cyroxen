import 'package:equatable/equatable.dart';

import '../api/api_error.dart';

/// UI state of one remote operation. Hand-written (no codegen): four cases
/// and exhaustive `switch` are all that is needed.
sealed class BaseState<T> extends Equatable {
  const BaseState();

  const factory BaseState.initial() = Initial<T>;
  const factory BaseState.loading() = Loading<T>;
  const factory BaseState.success(T data) = Success<T>;
  const factory BaseState.failure(ApiError error) = Failure<T>;

  bool get isLoading => this is Loading<T>;

  @override
  List<Object?> get props => const [];
}

final class Initial<T> extends BaseState<T> {
  const Initial();
}

final class Loading<T> extends BaseState<T> {
  const Loading();
}

final class Success<T> extends BaseState<T> {
  const Success(this.data);
  final T data;

  @override
  List<Object?> get props => [data];
}

final class Failure<T> extends BaseState<T> {
  const Failure(this.error);
  final ApiError error;

  @override
  List<Object?> get props => [error];
}
