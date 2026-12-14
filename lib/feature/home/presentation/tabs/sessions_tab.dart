import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../src/core/theme/app_colors.dart';
import '../../../../src/core/widgets/themed_scaffold.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../../data/home_mock_data.dart';
import '../widgets/cards.dart';

/// "User sessions" — super-admin-only audit tab.
class SessionsTab extends StatelessWidget {
  const SessionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return ThemedScaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeader(
              title: 'User sessions',
              subtitle: 'Super Admin only · Audit user sessions',
            ),
            SizedBox(height: 20.h),
            _AdminCard(
              active: HomeMockData.adminSessionCount,
              signedOut: HomeMockData.adminSignedOutCount,
            ),
            SizedBox(height: 20.h),
            Text(
              'Analyst sessions',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                color: c.textPrimary,
              ),
            ),
            SizedBox(height: 14.h),
            for (final session in HomeMockData.sessions) ...[
              SessionCard(session: session),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _AdminCard extends StatelessWidget {
  const _AdminCard({required this.active, required this.signedOut});

  final int active;
  final int signedOut;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_circle_outlined,
                size: 44.r,
                color: c.textSecondary,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alex Morgan',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      'Super Admin · Full privileges',
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: c.border, height: 1),
          SizedBox(height: 12.h),
          Text(
            '$active active sessions · $signedOut signed out',
            style: TextStyle(fontSize: 15.sp, color: c.textPrimary),
          ),
        ],
      ),
    );
  }
}
