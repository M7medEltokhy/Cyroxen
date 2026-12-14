import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../src/core/theme/app_colors.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../../data/home_mock_data.dart';

/// Timeline/mitigation card: time + status badge on top, title below,
/// optional detail, action lines, and optional footer action widget.
class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.time,
    required this.title,
    required this.status,
    this.detail,
    this.action,
    this.footer,
    this.onTap,
  });

  final String time;
  final String title;
  final String status;
  final String? detail;
  final String? action;
  final Widget? footer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                time,
                style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
              ),
              const Spacer(),
              StatusText(
                label: _statusLabel(status),
                color: _statusColor(status, c),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 19.sp,
              fontWeight: FontWeight.w700,
              color: c.textPrimary,
            ),
          ),
          if (detail != null) ...[
            SizedBox(height: 6.h),
            Text(
              detail!,
              style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
            ),
          ],
          if (action != null) ...[
            SizedBox(height: 4.h),
            Text(
              action!,
              style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
            ),
          ],
          if (footer != null) ...[
            SizedBox(height: 12.h),
            footer!,
          ],
        ],
      ),
    );
  }

  static String _statusLabel(String status) => switch (status) {
    'resolved' => 'RESOLVED',
    'pending' => 'PENDING',
    _ => 'ACTIVE',
  };

  static Color _statusColor(String status, AppColors c) => switch (status) {
    'resolved' => c.low,
    'pending' => c.medium,
    _ => c.accent,
  };
}

/// Report card on the Reports tab.
class ReportCard extends StatelessWidget {
  const ReportCard({super.key, required this.report, this.onTap});

  final ReportSummary report;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                report.id,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: c.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                report.checked ? 'Checked' : 'Not Checked',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: report.checked ? c.low : c.secondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            report.title,
            style: TextStyle(
              fontSize: 19.sp,
              fontWeight: FontWeight.w700,
              color: c.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            report.sentAt,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
          SizedBox(height: 2.h),
          Text(
            'To: ${report.recipient}',
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// Analyst session card on the Sessions tab.
class SessionCard extends StatelessWidget {
  const SessionCard({super.key, required this.session});

  final UserSession session;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  session.name,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
              ),
              Text(
                session.active ? 'Active' : 'Signed out',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: session.active ? c.primary : c.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            session.role,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
          SizedBox(height: 10.h),
          Divider(color: c.border, height: 1),
          SizedBox(height: 10.h),
          Text(
            '${session.loginAt}   ·   ${session.logoutAt}',
            style: TextStyle(fontSize: 15.sp, color: c.textPrimary),
          ),
          SizedBox(height: 4.h),
          Text(
            session.scope,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}
