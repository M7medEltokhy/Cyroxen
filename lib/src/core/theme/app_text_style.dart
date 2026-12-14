import 'package:flutter/material.dart';

/// Single typography scale shared by desktop, mobile and reusable components.
/// Source: Figma "Typography / Shared project scale".
///
/// Colors are intentionally NOT defined here, so the same styles work in both
/// dark and light mode. Color comes from the theme (ColorScheme /
/// DefaultTextStyle) or from `.copyWith(color: ...)` at the call site.
///
/// Naming: <role><size>. The size in the name keeps the scale explicit and
/// prevents arbitrary font sizes from leaking into feature code.
abstract final class AppTextStyle {
  /// Assumption: the Figma scale appears to use Inter. Verify, and bundle the
  /// font in pubspec.yaml under the same family name.
  static const String fontFamily = 'Inter';

  /// Assumption: every step in the scale is rendered semi-bold.
  static const FontWeight _weight = FontWeight.w600;

  // Metadata
  static const TextStyle metadata10 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: _weight,
    height: 16 / 10,
  );

  static const TextStyle metadata12 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: _weight,
    height: 16 / 12,
  );

  // Interface
  static const TextStyle interface14 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: _weight,
    height: 20 / 14,
  );

  static const TextStyle interface16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: _weight,
    height: 24 / 16,
  );

  // Section heading
  static const TextStyle heading18 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: _weight,
    height: 24 / 18,
  );

  static const TextStyle heading20 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: _weight,
    height: 28 / 20,
  );

  static const TextStyle heading24 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: _weight,
    height: 32 / 24,
  );

  // Page title
  static const TextStyle pageTitle32 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: _weight,
    height: 40 / 32,
  );

  /// Maps the scale onto Material text roles so built-in widgets (AppBar,
  /// ListTile, Button, TextField...) stay on the same scale. Every role is
  /// mapped on purpose: unmapped roles would fall back to Material defaults
  /// (e.g. displayLarge = 57), which are not part of this scale.
  ///
  /// Usage:
  /// ```dart
  /// ThemeData(
  ///   brightness: Brightness.dark,
  ///   textTheme: AppTextStyle.textTheme,
  /// )
  /// ```
  /// Colors are merged from the theme defaults because none are set here.
  static const TextTheme textTheme = TextTheme(
    displayLarge: pageTitle32,
    displayMedium: pageTitle32,
    displaySmall: pageTitle32,
    headlineLarge: pageTitle32,
    headlineMedium: heading24,
    headlineSmall: heading20,
    titleLarge: heading18,
    titleMedium: interface16,
    titleSmall: interface14,
    bodyLarge: interface16,
    bodyMedium: interface14,
    bodySmall: metadata12,
    labelLarge: interface14,
    labelMedium: metadata12,
    labelSmall: metadata10,
  );
}
