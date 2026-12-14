import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppThemes {
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);
  static ThemeData get light => _build(AppColors.light, Brightness.light);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final onColor = isDark ? c.onAccent : Colors.white;
    return ThemeData(
      useMaterial3: true,
      // Register the Inter font in pubspec.yaml; falls back to the default
      // font until then.
      fontFamily: 'Inter',
      scaffoldBackgroundColor: c.background,
      dividerColor: c.border,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.primary,
        onPrimary: onColor,
        secondary: c.secondary,
        onSecondary: onColor,
        error: c.critical,
        onError: onColor,
        surface: c.surface,
        onSurface: c.textPrimary,
      ),
      extensions: [c],
    );
  }
}
