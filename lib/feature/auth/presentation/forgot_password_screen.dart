import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../injector.dart';
import '../../../src/core/state/base_state.dart';
import '../../../src/core/navigation/app_router.dart';
import '../../../src/core/theme/app_colors.dart';
import '../../../src/core/widgets/auth_shell.dart';
import '../../../src/core/widgets/buttons.dart';
import '../../../src/core/widgets/custom_snack_bar.dart';
import 'controller/forgot_password_cubit.dart';

@RoutePage()
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ForgotPasswordCubit>(),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final cubit = context.read<ForgotPasswordCubit>();

    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (a, b) => a.request != b.request,
      listener: (context, state) {
        switch (state.request) {
          case Success():
            // The server always answers "sent" for valid requests.
            context.router.replace(const CheckEmailRoute());
          case Failure(:final error):
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                customSnackBar(error.code ?? error.message ?? ''),
              );
          case Initial() || Loading():
            break;
        }
      },
      child: AuthShell(
        child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Recover access',
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    color: c.textPrimary,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Enter your work email to request a password reset link.',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: c.textSecondary,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 24.h),
                _BoxedEmailField(controller: _email),
                SizedBox(height: 24.h),
                AccentButton(
                  label: 'Send reset link',
                  loading: state.request.isLoading,
                  onPressed:
                      state.request.isLoading
                          ? null
                          : () => cubit.submit(_email.text),
                ),
                SizedBox(height: 16.h),
                GhostButton(
                  label: 'Back to sign in',
                  onPressed: () => context.router.maybePop(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The boxed email field from the "Recover access" screen: filled surface
/// with the work-email label pinned inside, top-left.
class _BoxedEmailField extends StatelessWidget {
  const _BoxedEmailField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surfaceElevated,
        borderRadius: BorderRadius.circular(10.r),
        border: Border(
          bottom: BorderSide(color: c.accent, width: 1.4),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Work email',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: c.textPrimary,
              ),
            ),
            SizedBox(height: 4.h),
            TextField(
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              autofocus: true,
              style: TextStyle(fontSize: 17.sp, color: c.textPrimary),
              cursorColor: c.accent,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'you@company.com',
                hintStyle: TextStyle(fontSize: 17.sp, color: c.textSecondary),
                contentPadding: EdgeInsets.only(bottom: 4.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
