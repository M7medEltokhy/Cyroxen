import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../injector.dart';
import '../../../src/core/navigation/app_router.dart';
import '../../../src/core/state/base_state.dart';
import '../../../src/core/widgets/auth_shell.dart';
import '../../../src/core/widgets/buttons.dart';
import '../../../src/core/widgets/custom_snack_bar.dart';
import '../../../src/core/widgets/fields.dart';
import '../../../src/core/theme/app_colors.dart';
import '../domain/entities/auth_result.dart';
import '../domain/entities/auth_user.dart';
import '../data/data_sources/mobile_login_service.dart';
import 'controller/login_cubit.dart';
import 'controller/session_cubit.dart';

@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _submitting = false;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  void _show(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(customSnackBar(text));
  }

  void _onResult(BaseState<AuthResult> slot) {
    switch (slot) {
      case Failure<AuthResult>(:final error):
        _show(error.code ?? error.message ?? error.type.name);
      case Success<AuthResult>(:final data):
        // AuthSuccess is handled app-wide (session -> Home).
        if (data is AuthMfaRequired) {
          _show('MFA required (screen not built yet)');
        }
        if (data is AuthMfaSetupRequired) {
          _show('MFA setup required (screen not built yet)');
        }
      case Initial<AuthResult>() || Loading<AuthResult>():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final cubit = context.read<LoginCubit>();

    return MultiBlocListener(
      listeners: [
        BlocListener<LoginCubit, LoginState>(
          listenWhen: (a, b) => a.passwordLogin != b.passwordLogin,
          listener: (_, s) => _onResult(s.passwordLogin),
        ),
        BlocListener<LoginCubit, LoginState>(
          listenWhen: (a, b) => a.googleLogin != b.googleLogin,
          listener: (_, s) => _onResult(s.googleLogin),
        ),
      ],
      child: AuthShell(
        child: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            final busy =
                state.passwordLogin.isLoading ||
                state.googleLogin.isLoading ||
                _submitting;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w800,
                      color: c.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Text(
                    'Sign in to your secure workspace.',
                    style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
                  ),
                ),
                SizedBox(height: 24.h),
                AuthField(
                  label: 'Username',
                  hintText: 'Enter your username',
                  icon: Icons.person_outline,
                  controller: _identifier,
                  keyboardType: TextInputType.emailAddress,
                  onSubmitted: (_) => _submit(cubit),
                ),
                SizedBox(height: 20.h),
                AuthField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  icon: Icons.lock_outline,
                  controller: _password,
                  obscureText: _obscure,
                  onSubmitted: (_) => _submit(cubit),
                  trailing: GestureDetector(
                    onTap: () => setState(() => _obscure = !_obscure),
                    child: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: c.textSecondary,
                      size: 22.r,
                    ),
                  ),
                ),
                SizedBox(height: 18.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: busy
                        ? null
                        : () =>
                              context.router.push(const ForgotPasswordRoute()),
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                AccentButton(
                  label: 'Sign in',
                  loading: state.passwordLogin.isLoading || _submitting,
                  trailing: Icon(
                    Icons.chevron_right,
                    size: 24.r,
                    color: c.onAccent,
                  ),
                  onPressed: busy ? null : () => _submit(cubit),
                ),
                SizedBox(height: 16.h),
                _OrDivider(),
                SizedBox(height: 16.h),
                _GoogleButton(busy: busy, cubit: cubit, state: state),
                SizedBox(height: 18.h),
                Text(
                  'Access is restricted to authorized users.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: c.textSecondary),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _submit(LoginCubit cubit) async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();
    setState(() => _submitting = true);

    // Real sign-in path: POST /api/mobile/auth/login (analyst credentials,
    // stateless demo token). Works the moment the backend is hosted.
    final result = await getIt<MobileLoginService>().login(
      username: _identifier.text.trim(),
      password: _password.text,
    );
    if (!mounted) return;
    setState(() => _submitting = false);

    switch (result) {
      case MobileLoginSuccess(:final user):
        context.read<SessionCubit>().signedIn(user);
      case MobileLoginRejected():
        _show('Invalid username or password.');
      case MobileLoginUnreachable():
        // TODO(dev): backend not hosted yet — dev bypass straight to the
        // home shell so the app stays explorable. Delete this branch when
        // the backend goes live; wrong credentials then show the snackbar.
        context.read<SessionCubit>().signedIn(
          const AuthUser(
            id: 1,
            email: 'eltokhy@cyroxen.ai',
            displayName: 'Mohamed Eltokhy',
            role: UserRole.superAdmin,
            mfaEnabled: false,
          ),
        );
    }
  }
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Row(
      children: [
        Expanded(child: Divider(color: c.border, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            'or',
            style: TextStyle(fontSize: 14.sp, color: c.textSecondary),
          ),
        ),
        Expanded(child: Divider(color: c.border, thickness: 1)),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({
    required this.busy,
    required this.cubit,
    required this.state,
  });

  final bool busy;
  final LoginCubit cubit;
  final LoginState state;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final loading = state.googleLogin.isLoading;
    return SizedBox(
      height: 52.h,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          side: BorderSide(color: c.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        onPressed: busy ? null : cubit.signInWithGoogle,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              SizedBox.square(
                dimension: 18.r,
                child: CircularProgressIndicator(strokeWidth: 2.r),
              )
            else ...[
              Image.asset(
                'assets/images/google_logo.png',
                width: 20.r,
                height: 20.r,
              ),
              SizedBox(width: 10.w),
              Text(
                'Continue with Google',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
