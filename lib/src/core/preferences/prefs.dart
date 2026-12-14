import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The only class features touch for non-sensitive storage.
/// Tokens live in [TokenStorage] (secure storage), never here.
@lazySingleton
class Prefs {
  Prefs(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'theme_mode';

  /// Dark is the product's primary look, so it is the default.
  ThemeMode get themeMode => switch (_prefs.getString(_themeKey)) {
    'light' => ThemeMode.light,
    'system' => ThemeMode.system,
    _ => ThemeMode.dark,
  };

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode.name);
}
