import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import 'themed_scaffold.dart';

/// Shared shell of the pre-auth screens: the branded network-mesh header
/// (baked per theme from the Figma art) + a surface card with the content.
class AuthShell extends StatelessWidget {
  const AuthShell({super.key, required this.child, this.footer});

  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ThemedScaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1432 / 760,
              child: Image.asset(
                dark
                    ? 'assets/images/auth_header_dark.png'
                    : 'assets/images/auth_header_light.png',
                width: double.infinity,
                fit: BoxFit.fitWidth,
                gaplessPlayback: true,
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: c.surface,
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(color: c.border),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(24.r),
                                child: child,
                              ),
                            ),
                          ),
                          ?footer,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
