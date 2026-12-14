import 'package:equatable/equatable.dart';

class MfaSetupInfo extends Equatable {
  const MfaSetupInfo({required this.secret, required this.otpauthUri});

  final String secret;

  /// Render this as a QR code.
  final String otpauthUri;

  @override
  List<Object?> get props => [secret, otpauthUri];
}
