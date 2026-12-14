import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../src/core/navigation/app_router.dart';
import '../../../../src/core/theme/app_colors.dart';
import '../../../../src/core/widgets/empty_state_view.dart';
import '../../../../src/core/widgets/themed_scaffold.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../controller/home_feed_cubit.dart';
import '../widgets/alerts_actions_chart.dart';
import '../widgets/cards.dart';

/// "Security overview" — the Events tab.
class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final state = context.watch<HomeFeedCubit>().state;
    final feed = state.feed.dashboard;
    final isEmpty =
        !state.loading &&
        feed.windowLabel == 'no data' &&
        feed.bins.isEmpty &&
        feed.events.isEmpty &&
        feed.alertsToday == 0 &&
        feed.actionsToday == 0;
    if (isEmpty) {
      return ThemedScaffold(
        body: EmptyStateView(
          title: 'No security events yet',
          message:
              'Alerts, timeline activity, and response actions will appear here once logs arrive.',
          onRefresh: () => context.read<HomeFeedCubit>().load(),
        ),
      );
    }
    final subtitle = feed.windowLabel == 'no data'
        ? 'Today · 00:00–24:00 UTC'
        : 'Today · ${feed.windowLabel}';

    return ThemedScaffold(
      body: RefreshIndicator(
        onRefresh: () => context.read<HomeFeedCubit>().load(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeletonizer(
                enabled: state.loading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton.keep(
                      child: Text(
                        'Security overview',
                        style: TextStyle(
                          fontSize: 34.sp,
                          fontWeight: FontWeight.w800,
                          color: c.textPrimary,
                          height: 1.15,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: c.textSecondary,
                        height: 1.35,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            value: feed.alertsToday.toString(),
                            label: 'Alerts · today',
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _StatCard(
                            value: feed.actionsToday.toString(),
                            label: 'Actions · today',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Alerts & actions',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 19.sp,
                                    fontWeight: FontWeight.w700,
                                    color: c.textPrimary,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                '2h bins',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: c.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Skeleton.replace(
                            replacement: const _ChartSkeleton(),
                            child: AlertsActionsChart(bins: feed.bins),
                          ),
                          SizedBox(height: 8.h),
                          const ChartLegend(),
                          SizedBox(height: 10.h),
                          Text(
                            'Count per 2 hours · Today (UTC)',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: c.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Divider(color: c.border),
                    SizedBox(height: 16.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Skeleton.keep(
                            child: Text(
                              'Event timeline',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                                color: c.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Padding(
                          padding: EdgeInsets.only(bottom: 3.h),
                          child: Text(
                            feed.windowLabel == 'no data'
                                ? 'No data'
                                : feed.windowLabel,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: c.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '${feed.events.length} of ${feed.alertsToday} alerts shown · ${feed.actionsToday} response actions',
                      style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
                    ),
                    SizedBox(height: 14.h),
                    for (final event in feed.events) ...[
                      EventCard(
                        time: event.time,
                        title: event.title,
                        status: event.status,
                        onTap: () => context.router.push(
                          EventDetailsRoute(id: event.id),
                        ),
                      ),
                      SizedBox(height: 12.h),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChartSkeleton extends StatelessWidget {
  const _ChartSkeleton();

  static const _heights = <double>[
    0.35,
    0.55,
    0.40,
    0.70,
    0.45,
    0.60,
    0.65,
    0.50,
    0.75,
    0.85,
    0.55,
    0.95,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: Padding(
        padding: EdgeInsets.only(left: 28.w, top: 8.h, bottom: 20.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final factor in _heights)
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Bone(
                    width: 7.w,
                    height: 210.h * factor,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(3.r),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Bone(
                    width: 7.w,
                    height: 210.h * (factor * 0.68),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(3.r),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(vertical: 18.h),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w800,
              color: c.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}
