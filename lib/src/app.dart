import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../feature/auth/presentation/controller/session_cubit.dart';
import '../feature/home/presentation/controller/home_feed_cubit.dart';
import '../injector.dart';
import 'core/controller/theme_cubit.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_themes.dart';

class CyroxenApp extends StatefulWidget {
  const CyroxenApp({super.key});

  @override
  State<CyroxenApp> createState() => _CyroxenAppState();
}

class _CyroxenAppState extends State<CyroxenApp> {
  final _router = getIt<AppRouter>();
  // Created once: calling config() on every rebuild would reset navigation.
  late final _routerConfig = _router.config();

  void _onSessionChanged(SessionState state) {
    switch (state) {
      case SessionAuthenticated():
        unawaited(_router.replaceAll([const HomeRoute()]));
      case SessionUnauthenticated():
        unawaited(_router.replaceAll([const LoginRoute()]));
      case SessionUnknown() || SessionRestoreFailed():
        break; // The splash screen handles these.
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<SessionCubit>()),
        BlocProvider.value(value: getIt<HomeFeedCubit>()),
        BlocProvider.value(value: getIt<ThemeCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        builder: (context, _) => BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, mode) => MaterialApp.router(
            title: 'CYROXEN',
            debugShowCheckedModeBanner: false,
            themeMode: mode,
            theme: AppThemes.light,
            darkTheme: AppThemes.dark,
            routerConfig: _routerConfig,
            builder: (context, child) {
              final c = AppColors.of(context);
              return SkeletonizerConfig(
                data: SkeletonizerConfigData(
                  effectResolver: (brightness) => ShimmerEffect(
                    baseColor: c.surfaceElevated,
                    highlightColor: brightness == Brightness.dark
                        ? Color.lerp(c.surfaceElevated, c.border, 0.75)!
                        : c.surface,
                  ),
                  enableSwitchAnimation: true,
                ),
                child: BlocListener<SessionCubit, SessionState>(
                  listener: (_, state) => _onSessionChanged(state),
                  child: child ?? const SizedBox.shrink(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
