import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../feature/auth/presentation/check_email_screen.dart';
import '../../../feature/auth/presentation/forgot_password_screen.dart';
import '../../../feature/auth/presentation/login_screen.dart';
import '../../../feature/auth/presentation/splash_screen.dart';
import '../../../feature/home/presentation/event_details_screen.dart';
import '../../../feature/home/presentation/home_shell_screen.dart';
import '../../../feature/home/presentation/report_details_screen.dart';

part 'app_router.gr.dart';

/// Single router. Navigation after auth changes is driven from `app.dart`
/// (session state -> `replaceAll`), so there are no route guards to keep in sync.
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  static Widget _fadeSlideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.025),
      end: Offset.zero,
    ).animate(curved);
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(position: slide, child: child),
    );
  }

  static const _authTransitionDuration = Duration(milliseconds: 420);
  static const _authReverseDuration = Duration(milliseconds: 260);

  @override
  List<AutoRoute> get routes => [
    CustomRoute(
      page: SplashRoute.page,
      initial: true,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
    CustomRoute(
      page: LoginRoute.page,
      transitionsBuilder: _fadeSlideTransition,
      duration: _authTransitionDuration,
      reverseDuration: _authReverseDuration,
    ),
    CustomRoute(
      page: ForgotPasswordRoute.page,
      transitionsBuilder: _fadeSlideTransition,
      duration: _authTransitionDuration,
      reverseDuration: _authReverseDuration,
    ),
    CustomRoute(
      page: CheckEmailRoute.page,
      transitionsBuilder: _fadeSlideTransition,
      duration: _authTransitionDuration,
      reverseDuration: _authReverseDuration,
    ),
    CustomRoute(
      page: HomeRoute.page,
      transitionsBuilder: _fadeSlideTransition,
      duration: _authTransitionDuration,
      reverseDuration: _authReverseDuration,
    ),
    AutoRoute(page: EventDetailsRoute.page),
    AutoRoute(page: ReportDetailsRoute.page),
  ];
}
