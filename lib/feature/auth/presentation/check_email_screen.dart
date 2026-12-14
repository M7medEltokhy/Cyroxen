import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../src/core/navigation/app_router.dart';
import '../../../src/core/theme/app_colors.dart';
import '../../../src/core/widgets/auth_shell.dart';
import '../../../src/core/widgets/buttons.dart';

/// Shown after a password-reset link (or sign-in link) was requested.
@RoutePage()
class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AuthShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Check your email',
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: c.textPrimary,
            ),
          ),
          SizedBox(height: 20.h),
          _Paragraph(
            'A sign-in link has been requested for your work email.',
            c,
          ),
          SizedBox(height: 16.h),
          _Paragraph(
            'If the address is registered, you will receive an email with the next steps.',
            c,
          ),
          SizedBox(height: 16.h),
          _Paragraph(
            'Check your spam folder if you cannot find the message.',
            c,
          ),
          SizedBox(height: 28.h),
          AccentButton(
            label: 'Back to sign in',
            onPressed: () => context.router.replaceAll([const LoginRoute()]),
          ),
        ],
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  const _Paragraph(this.text, this.c);

  final String text;
  final AppColors c;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16.sp,
        color: c.textSecondary,
        height: 1.45,
      ),
    );
  }
}
