import 'package:equatable/equatable.dart';

enum UserRole {
  analyst,
  superAdmin,
  unknown;

  /// Unknown roles are treated as least privilege by the UI.
  static UserRole parse(String? value) => switch (value) {
    'analyst' => UserRole.analyst,
    'super_admin' => UserRole.superAdmin,
    _ => UserRole.unknown,
  };
}

class AuthUser extends Equatable {
  const AuthUser({
    required this.id,
    required this.email,
    required this.role,
    required this.mfaEnabled,
    this.displayName,
    this.photoUrl,
    this.lastLoginAt,
  });

  final int id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final UserRole role;
  final bool mfaEnabled;
  final DateTime? lastLoginAt;

  bool get isSuperAdmin => role == UserRole.superAdmin;

  @override
  List<Object?> get props => [
    id,
    email,
    displayName,
    photoUrl,
    role,
    mfaEnabled,
    lastLoginAt,
  ];
}
