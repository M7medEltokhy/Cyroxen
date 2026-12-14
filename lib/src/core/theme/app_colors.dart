import 'package:flutter/material.dart';

/// Semantic color tokens, copied from the Figma variables (dark/light).
/// `accent` is the primary button fill. In the Figma specimens it is cyan
/// in both themes; confirm this with the designer.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.onAccent,
    required this.critical,
    required this.high,
    required this.medium,
    required this.low,
    required this.info,
    required this.unknown,
    required this.dataNetworkTraffic,
    required this.dataFailedLogins,
    required this.dataSuccessfulLogins,
    required this.dataMalwareDetections,
    required this.dataSuspiciousActivity,
    required this.dataSystemEvents,
  });

  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color onAccent;
  final Color critical;
  final Color high;
  final Color medium;
  final Color low;
  final Color info;
  final Color unknown;
  final Color dataNetworkTraffic;
  final Color dataFailedLogins;
  final Color dataSuccessfulLogins;
  final Color dataMalwareDetections;
  final Color dataSuspiciousActivity;
  final Color dataSystemEvents;

  static const dark = AppColors(
    background: Color(0xFF080D18),
    surface: Color(0xFF101827),
    surfaceElevated: Color(0xFF182438),
    border: Color(0xFF25344A),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    primary: Color(0xFF38BDF8),
    secondary: Color(0xFFA78BFA),
    accent: Color(0xFF38BDF8),
    onAccent: Color(0xFF080D18),
    critical: Color(0xFFEF4444),
    high: Color(0xFFF97316),
    medium: Color(0xFFFBBF24),
    low: Color(0xFF22C55E),
    info: Color(0xFF38BDF8),
    unknown: Color(0xFF94A3B8),
    dataNetworkTraffic: Color(0xFF38BDF8),
    dataFailedLogins: Color(0xFFF97316),
    dataSuccessfulLogins: Color(0xFF22C55E),
    dataMalwareDetections: Color(0xFFEF4444),
    dataSuspiciousActivity: Color(0xFFA78BFA),
    dataSystemEvents: Color(0xFF94A3B8),
  );

  static const light = AppColors(
    background: Color(0xFFF4F7FB),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFEAF0F7),
    border: Color(0xFFCBD5E1),
    textPrimary: Color(0xFF080D18),
    textSecondary: Color(0xFF475569),
    primary: Color(0xFF0369A1),
    secondary: Color(0xFF6D28D9),
    accent: Color(0xFF38BDF8),
    onAccent: Color(0xFF080D18),
    critical: Color(0xFFB91C1C),
    high: Color(0xFFC2410C),
    medium: Color(0xFFA16207),
    low: Color(0xFF15803D),
    info: Color(0xFF0369A1),
    unknown: Color(0xFF475569),
    dataNetworkTraffic: Color(0xFF0369A1),
    dataFailedLogins: Color(0xFFC2410C),
    dataSuccessfulLogins: Color(0xFF15803D),
    dataMalwareDetections: Color(0xFFB91C1C),
    dataSuspiciousActivity: Color(0xFF6D28D9),
    dataSystemEvents: Color(0xFF475569),
  );

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? onAccent,
    Color? critical,
    Color? high,
    Color? medium,
    Color? low,
    Color? info,
    Color? unknown,
    Color? dataNetworkTraffic,
    Color? dataFailedLogins,
    Color? dataSuccessfulLogins,
    Color? dataMalwareDetections,
    Color? dataSuspiciousActivity,
    Color? dataSystemEvents,
  }) => AppColors(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    surfaceElevated: surfaceElevated ?? this.surfaceElevated,
    border: border ?? this.border,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    primary: primary ?? this.primary,
    secondary: secondary ?? this.secondary,
    accent: accent ?? this.accent,
    onAccent: onAccent ?? this.onAccent,
    critical: critical ?? this.critical,
    high: high ?? this.high,
    medium: medium ?? this.medium,
    low: low ?? this.low,
    info: info ?? this.info,
    unknown: unknown ?? this.unknown,
    dataNetworkTraffic: dataNetworkTraffic ?? this.dataNetworkTraffic,
    dataFailedLogins: dataFailedLogins ?? this.dataFailedLogins,
    dataSuccessfulLogins: dataSuccessfulLogins ?? this.dataSuccessfulLogins,
    dataMalwareDetections: dataMalwareDetections ?? this.dataMalwareDetections,
    dataSuspiciousActivity:
        dataSuspiciousActivity ?? this.dataSuspiciousActivity,
    dataSystemEvents: dataSystemEvents ?? this.dataSystemEvents,
  );

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      high: Color.lerp(high, other.high, t)!,
      medium: Color.lerp(medium, other.medium, t)!,
      low: Color.lerp(low, other.low, t)!,
      info: Color.lerp(info, other.info, t)!,
      unknown: Color.lerp(unknown, other.unknown, t)!,
      dataNetworkTraffic: Color.lerp(
        dataNetworkTraffic,
        other.dataNetworkTraffic,
        t,
      )!,
      dataFailedLogins: Color.lerp(
        dataFailedLogins,
        other.dataFailedLogins,
        t,
      )!,
      dataSuccessfulLogins: Color.lerp(
        dataSuccessfulLogins,
        other.dataSuccessfulLogins,
        t,
      )!,
      dataMalwareDetections: Color.lerp(
        dataMalwareDetections,
        other.dataMalwareDetections,
        t,
      )!,
      dataSuspiciousActivity: Color.lerp(
        dataSuspiciousActivity,
        other.dataSuspiciousActivity,
        t,
      )!,
      dataSystemEvents: Color.lerp(
        dataSystemEvents,
        other.dataSystemEvents,
        t,
      )!,
    );
  }
}
