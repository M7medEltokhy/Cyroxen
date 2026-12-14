abstract interface class GoogleIdTokenProvider {
  /// Returns a Google ID token, or null if the user cancelled.
  Future<String?> getIdToken();

  Future<void> signOut();
}
