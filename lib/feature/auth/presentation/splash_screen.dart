import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../src/core/theme/app_colors.dart';
import '../../../src/core/widgets/buttons.dart';
import '../../../src/core/widgets/themed_scaffold.dart';
import 'controller/session_cubit.dart';

/// ---------------------------------------------------------------------------
/// Splash timing constants — tweak these for a faster/slower reveal.
/// ---------------------------------------------------------------------------
abstract final class SplashTimings {
  /// Total reveal duration (ambience + logo + wordmark entrance).
  static const reveal = Duration(milliseconds: 1100);

  /// One full loop of the bottom progress sweep.
  static const sweepLoop = Duration(milliseconds: 1400);
}

/// Branded launch screen: a quiet, depth-lit canvas, an optically-centred
/// logo lockup, and a thin progress sweep while [SessionCubit.restore]
/// resolves. Navigation away from here is driven by the session listener
/// in `app.dart`.
@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _ambience;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _wordmarkFade;
  late final Animation<Offset> _wordmarkSlide;
  late final Animation<double> _barFade;
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    // Pre-decode post-splash images during the splash reveal window so
    // transitioning to LoginScreen never drops frames decoding large PNGs.
    for (final asset in const [
      'assets/images/auth_header_dark.png',
      'assets/images/auth_header_light.png',
      'assets/images/google_logo.png',
      'assets/images/logo_without_bg.png',
    ]) {
      unawaited(precacheImage(AssetImage(asset), context).catchError((_) {}));
    }
  }

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: SplashTimings.reveal);

    // Ambience eases in early and settles — it never flares at the end.
    _ambience = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );

    // Logo: clean ease-out scale + fade (0 → 50%).
    _logoScale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.05, 0.50, curve: Curves.easeOutCubic),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.05, 0.40, curve: Curves.easeOut),
    );

    // Wordmark: rises gently once the logo settles (40% → 80%).
    _wordmarkFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.40, 0.80, curve: Curves.easeOut),
    );
    _wordmarkSlide = Tween<Offset>(begin: const Offset(0, 26), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _ctrl,
            curve: const Interval(0.40, 0.80, curve: Curves.easeOutCubic),
          ),
        );

    // Progress sweep appears last and stays subtle.
    _barFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.65, 1.0, curve: Curves.easeOut),
    );

    _ctrl.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // First Flutter frame is on screen: hand off from the native launch
      // screen to this animated splash with no flash in between.
      FlutterNativeSplash.remove();
      if (mounted) context.read<SessionCubit>().restore();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;

    return ThemedScaffold(
      body: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              _AmbienceBackdrop(dark: dark, c: c, intensity: _ambience.value),
              // Cross-fade from the native launch color (see
              // flutter_native_splash.yaml) to the theme background so the
              // engine hand-off is seamless — no color jump.
              IgnorePointer(
                child: Opacity(
                  opacity: 1.0 - _ambience.value,
                  child: const ColoredBox(color: Color(0xFF0F203A)),
                ),
              ),
              // Fine grain kills gradient banding and adds a premium feel.
              const RepaintBoundary(child: _GrainOverlay()),
              SafeArea(
                child: Column(
                  children: [
                    // Optically-centred lockup: slightly more space above
                    // than below the wordmark block.
                    const Spacer(flex: 6),
                    // Same boxed tile as the login header.
                    Opacity(
                      opacity: _logoFade.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 170.r,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    SlideTransition(
                      position: _wordmarkSlide,
                      child: FadeTransition(
                        opacity: _wordmarkFade,
                        child: Text(
                          'SECURITY OPERATIONS',
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 3.6,
                            color: c.textSecondary,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(flex: 5),
                    Opacity(
                      opacity: _barFade.value,
                      child: _BottomStatus(c: c),
                    ),
                    SizedBox(height: 56.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Quiet radial lift behind the lockup. The contrast is deliberately low
/// (bigger banding distance) and the grain overlay masks the remaining steps.
class _AmbienceBackdrop extends StatelessWidget {
  const _AmbienceBackdrop({
    required this.dark,
    required this.c,
    required this.intensity,
  });

  final bool dark;
  final AppColors c;
  final double intensity;

  @override
  Widget build(BuildContext context) {
    // Dark: brand navy lift. Light: airy cool wash on the paper background.
    // Keep the centre-to-edge delta small — heavy deltas band badly.
    final center = dark ? const Color(0xFF15284A) : const Color(0xFFDCE7F8);
    final mid = dark ? const Color(0x0015284A) : const Color(0x00DCE7F8);
    final edge = c.background;

    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(color: c.background),
        child: Opacity(
          opacity: intensity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.18),
                radius: 1.15,
                colors: [center, mid, edge],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}

/// A one-frame grain layer: thousands of 1px dots at ~2% alpha in both
/// directions (lighter + darker). This dithers the gradient's banding and
/// gives the flat canvas a subtle film texture. Painted once inside a
/// [RepaintBoundary] so it never costs a repaint.
class _GrainOverlay extends StatelessWidget {
  const _GrainOverlay();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: CustomPaint(
        size: Size.infinite,
        painter: _GrainPainter(dark: dark),
      ),
    );
  }
}

class _GrainPainter extends CustomPainter {
  _GrainPainter({required this.dark});

  final bool dark;

  static final math.Random _random = math.Random(
    7,
  ); // fixed seed = stable texture

  @override
  void paint(Canvas canvas, Size size) {
    const dotCount = 2600;
    final lightPoints = <Offset>[];
    final darkPoints = <Offset>[];
    for (var i = 0; i < dotCount; i++) {
      final point = Offset(
        _random.nextDouble() * size.width,
        _random.nextDouble() * size.height,
      );
      if (_random.nextBool()) {
        lightPoints.add(point);
      } else {
        darkPoints.add(point);
      }
    }
    final alpha = dark ? 0.022 : 0.018;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    paint.color = Colors.white.withValues(alpha: alpha);
    canvas.drawPoints(ui.PointMode.points, lightPoints, paint);

    paint.color = Colors.black.withValues(alpha: alpha);
    canvas.drawPoints(ui.PointMode.points, darkPoints, paint);
  }

  @override
  bool shouldRepaint(covariant _GrainPainter oldDelegate) =>
      oldDelegate.dark != dark;
}

/// Bottom area: a thin indeterminate sweep while restoring,
/// or a retry action if restore failed.
class _BottomStatus extends StatelessWidget {
  const _BottomStatus({required this.c});
  final AppColors c;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionCubit, SessionState>(
      builder: (context, state) {
        if (state is SessionRestoreFailed) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Cannot reach the server',
                  style: TextStyle(fontSize: 14.sp, color: c.textSecondary),
                ),
                SizedBox(height: 14.h),
                AccentButton(
                  label: 'Retry',
                  height: 46.h,
                  fontSize: 15,
                  onPressed: context.read<SessionCubit>().restore,
                ),
              ],
            ),
          );
        }
        return SizedBox(
          width: 132.w,
          child: _AccentSweep(color: c.accent, track: c.border),
        );
      },
    );
  }
}

/// Minimal accent sweep — a crisp moving segment.
class _AccentSweep extends StatefulWidget {
  const _AccentSweep({required this.color, required this.track});
  final Color color;
  final Color track;

  @override
  State<_AccentSweep> createState() => _AccentSweepState();
}

class _AccentSweepState extends State<_AccentSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: SplashTimings.sweepLoop)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, _) => CustomPaint(
            painter: _SweepPainter(
              t: _ctrl.value,
              color: widget.color,
              track: widget.track,
            ),
          ),
        ),
      ),
    );
  }
}

class _SweepPainter extends CustomPainter {
  _SweepPainter({required this.t, required this.color, required this.track});

  final double t;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(2),
    );
    // The track reads on both themes at this opacity.
    canvas.drawRRect(r, Paint()..color = track.withValues(alpha: 0.55));

    const seg = 0.42;
    // Ease the segment so it accelerates in and decelerates out.
    final eased = Curves.easeInOut.transform(t);
    final start = (eased * (1 + seg)) - seg;
    final left = (start * size.width).clamp(0.0, size.width);
    final right = ((start + seg) * size.width).clamp(0.0, size.width);
    if (right > left) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(left, 0, right, size.height),
          const Radius.circular(2),
        ),
        Paint()..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SweepPainter old) =>
      old.t != t || old.color != color || old.track != track;
}
