import 'package:injectable/injectable.dart';

/// Build-time configuration, supplied with `--dart-define-from-file`.
///
/// Never put secrets here: anything compiled into the app can be extracted.
@lazySingleton
class AppConfig {
  const AppConfig();

  /// The Android emulator reaches the host machine through 10.0.2.2.
  String get baseUrl => const String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://10.0.2.2:5086',
  );
}
