import 'package:equatable/equatable.dart';

enum ApiErrorType {
  noConnection,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  validation,
  server,
  cancelled,
  unknown,
}

/// A failure as a value. The core never builds user-facing text:
/// [message] is whatever the server sent (may be null) and [code] is the
/// machine-readable code (e.g. `invalid_code`). The UI decides what to show.
class ApiError extends Equatable {
  const ApiError({
    required this.type,
    this.message,
    this.code,
    this.statusCode,
  });

  final ApiErrorType type;
  final String? message;
  final String? code;
  final int? statusCode;

  @override
  List<Object?> get props => [type, message, code, statusCode];
}
