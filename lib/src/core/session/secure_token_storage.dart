import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import 'auth_tokens.dart';
import 'token_storage.dart';

@LazySingleton(as: TokenStorage)
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';
  static const _expiresKey = 'access_expires_at';

  @override
  Future<AuthTokens?> read() async {
    try {
      final values = await Future.wait([
        _storage.read(key: _accessKey),
        _storage.read(key: _refreshKey),
        _storage.read(key: _expiresKey),
      ]);
      final access = values[0];
      final refresh = values[1];
      if (access == null || refresh == null) return null;
      return AuthTokens(
        accessToken: access,
        refreshToken: refresh,
        accessExpiresAt:
            DateTime.tryParse(values[2] ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
    } catch (_) {
      // A broken keystore is treated as "no session".
      return null;
    }
  }

  @override
  Future<void> save(AuthTokens tokens) => Future.wait([
    _storage.write(key: _accessKey, value: tokens.accessToken),
    _storage.write(key: _refreshKey, value: tokens.refreshToken),
    _storage.write(
      key: _expiresKey,
      value: tokens.accessExpiresAt.toUtc().toIso8601String(),
    ),
  ]);

  @override
  Future<void> clear() => Future.wait([
    _storage.delete(key: _accessKey),
    _storage.delete(key: _refreshKey),
    _storage.delete(key: _expiresKey),
  ]);
}
