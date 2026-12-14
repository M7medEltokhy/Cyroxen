import 'package:cyroxen/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


/// Accent (cyan) filled button — the primary action of every screen.
class AccentButton extends StatelessWidget {
  const AccentButton({
    super.key,
    required this.label,
    this.onPressed,
    this.trailing,
    this.loading = false,
    this.height,
    this.fontSize,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? trailing;
  final bool loading;
  final double? height;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final disabled = onPressed == null || loading;
    return SizedBox(
      height: height ?? 54.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: disabled ? c.accent.withValues(alpha: 0.55) : c.accent,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: TextButton(
          style: TextButton.styleFrom(
            foregroundColor: c.onAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          onPressed: disabled ? null : onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (loading)
                SizedBox.square(
                  dimension: 18.r,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.r,
                    color: c.onAccent,
                  ),
                )
              else ...[
                Text(
                  label,
                  style: TextStyle(
                    fontSize: (fontSize ?? 18).sp,
                    fontWeight: FontWeight.w700,
                    color: c.onAccent,
                  ),
                ),
                if (trailing != null) ...[SizedBox(width: 10.w), trailing!],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Outlined button — secondary actions ("Back to sign in", "Back", ...).
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    this.onPressed,
    this.height,
    this.fontSize,
  });

  final String label;
  final VoidCallback? onPressed;
  final double? height;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return SizedBox(
      height: height ?? 54.h,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          side: BorderSide(color: c.border, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(
            fontSize: (fontSize ?? 18).sp,
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
      ),
    );
  }
}
