/// Envelope used by every `/api/auth/*` endpoint:
/// `{ success, message, data, code? }`.
class RemoteResponse<T> {
  const RemoteResponse({
    required this.success,
    this.message,
    this.data,
    this.code,
  });

  final bool success;
  final String? message;
  final T? data;
  final String? code;

  factory RemoteResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    final raw = json['data'];
    return RemoteResponse<T>(
      success: json['success'] == true,
      message: json['message'] is String ? json['message'] as String : null,
      code: json['code'] is String ? json['code'] as String : null,
      data: raw == null ? null : fromJsonT(raw),
    );
  }
}
