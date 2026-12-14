import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

/// Branded empty-state page shown when an API feed returns no data.
///
/// Uses the Cyroxen emblem (`logo_without_bg.png`) inside a soft radar halo so
/// it adapts cleanly to both light and dark themes with zero extra assets.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.title,
    required this.message,
    this.badge = 'NO DATA',
    this.onRefresh,
    this.refreshLabel = 'Refresh',
  });

  final String title;
  final String message;
  final String? badge;
  final Future<void> Function()? onRefresh;
  final String refreshLabel;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final tint = dark ? c.accent : c.primary;

    final content = LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - 48.h).clamp(
                0.0,
                double.infinity,
              ),
            ),
            child: Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
                builder: (context, t, child) => Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 10 * (1 - t)),
                    child: child,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _LogoEmblem(c: c, tint: tint),
                    if (badge != null) ...[
                      SizedBox(height: 20.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: tint.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: tint.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          badge!,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                            color: tint,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 16.h),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        color: c.textPrimary,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 300.w),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: c.textSecondary,
                          height: 1.45,
                        ),
                      ),
                    ),
                    if (onRefresh != null) ...[
                      SizedBox(height: 24.h),
                      SizedBox(
                        height: 46.h,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: c.textPrimary,
                            side: BorderSide(color: c.border),
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          onPressed: () => onRefresh!(),
                          icon: Icon(Icons.refresh_rounded, size: 20.r),
                          label: Text(
                            refreshLabel,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    if (onRefresh == null) return content;
    return RefreshIndicator(onRefresh: onRefresh!, child: content);
  }
}

class _LogoEmblem extends StatelessWidget {
  const _LogoEmblem({required this.c, required this.tint});

  final AppColors c;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 136.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 136.r,
            height: 136.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: tint.withValues(alpha: 0.05),
              border: Border.all(color: c.border.withValues(alpha: 0.7)),
            ),
          ),
          Container(
            width: 102.r,
            height: 102.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.surface,
              border: Border.all(color: tint.withValues(alpha: 0.28)),
            ),
          ),
          Image.asset(
            'assets/images/logo_without_bg.png',
            width: 64.r,
            height: 64.r,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
