import 'package:cyroxen/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Screen heading: big bold title with a muted subtitle below it.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 34.sp,
            fontWeight: FontWeight.w800,
            color: c.textPrimary,
            height: 1.15,
          ),
        ),
        if (subtitle != null) ...[
          SizedBox(height: 8.h),
          Text(
            subtitle!,
            style: TextStyle(
              fontSize: 16.sp,
              color: c.textSecondary,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }
}

/// The standard card: surface fill, 1px border, 16 radius.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.radius,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular((radius ?? 16).r),
      side: BorderSide(color: c.border),
    );
    final content = Padding(
      padding: padding ?? EdgeInsets.all(20.r),
      child: child,
    );
    if (onTap == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular((radius ?? 16).r),
          border: Border.all(color: c.border),
        ),
        child: content,
      );
    }
    return Material(
      color: c.surface,
      shape: shape,
      child: InkWell(
        borderRadius: BorderRadius.circular((radius ?? 16).r),
        onTap: onTap,
        child: content,
      ),
    );
  }
}

/// Big-number summary card ("18 actions completed", "3 sent", ...).
class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                    color: c.textPrimary,
                    height: 1.15,
                  ),
                ),
              ),
              if (trailing != null)
                Text(
                  trailing!,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: c.textSecondary,
                  ),
                ),
            ],
          ),
          if (subtitle != null) ...[
            SizedBox(height: 10.h),
            Text(
              subtitle!,
              style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}

/// Small colored status word ("RESOLVED", "Not Checked", "Active"...).
class StatusText extends StatelessWidget {
  const StatusText({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: 0.2,
      ),
    );
  }
}

/// Label/value row used by the Event details and Report details screens.
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.multiline = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool multiline;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(bottom: BorderSide(color: c.border)),
      ),
      padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontSize: multiline ? 17.sp : 19.sp,
              fontWeight: FontWeight.w700,
              color: valueColor ?? c.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
