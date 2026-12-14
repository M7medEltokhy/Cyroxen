import 'package:injectable/injectable.dart';

import '../../domain/services/google_id_token_provider.dart';

/// Placeholder so the graph resolves. Replace with an implementation built on
/// the `google_sign_in` package (needs the backend's web client ID as the
/// server client ID, and the Android SHA-1 registered in Google Cloud).
@LazySingleton(as: GoogleIdTokenProvider)
class UnconfiguredGoogleIdTokenProvider implements GoogleIdTokenProvider {
  @override
  Future<String?> getIdToken() =>
      throw UnimplementedError('Google Sign-In is not configured yet.');

  @override
  Future<void> signOut() async {}
}
