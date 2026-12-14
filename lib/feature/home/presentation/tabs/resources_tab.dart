import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../src/core/theme/app_colors.dart';
import '../../../../src/core/widgets/empty_state_view.dart';
import '../../../../src/core/widgets/themed_scaffold.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../../data/home_mock_data.dart' show ResourceMetric;
import '../controller/home_feed_cubit.dart';

/// "Resource monitoring" — the Resources tab.
class ResourcesTab extends StatelessWidget {
  const ResourcesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeFeedCubit>().state;
    final resources = state.feed.resources;
    if (!state.loading && resources.metrics.isEmpty) {
      return ThemedScaffold(
        body: EmptyStateView(
          title: 'No resource metrics',
          message:
              'Host utilization telemetry will appear here once the backend reports metrics.',
          onRefresh: () => context.read<HomeFeedCubit>().load(),
        ),
      );
    }
    return ThemedScaffold(
      body: RefreshIndicator(
        onRefresh: () => context.read<HomeFeedCubit>().load(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeader(
                title: 'Resource monitoring',
                subtitle: 'System utilization · Updated just now',
              ),
              SizedBox(height: 20.h),
              Skeletonizer(
                enabled: state.loading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SummaryCard(
                      title: 'All services operational',
                      subtitle:
                          '${resources.monitoredResources} monitored resources',
                    ),
                    SizedBox(height: 14.h),
                    _MetricsStrip(metrics: resources.metrics),
                    SizedBox(height: 14.h),
                    for (final metric in resources.metrics) ...[
                      _GaugeCard(metric: metric),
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

/// CPU / Memory / Storage / Network quick-read strip.
class _MetricsStrip extends StatelessWidget {
  const _MetricsStrip({required this.metrics});

  final List<ResourceMetric> metrics;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final cells = metrics;
    return Row(
      children: [
        for (var i = 0; i < cells.length; i++) ...[
          if (i > 0) SizedBox(width: 3.w),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: c.surface,
                border: Border(
                  bottom: BorderSide(color: c.border),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Column(
                children: [
                  Text(
                    _shortTitle(cells[i].title),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    cells[i].value,
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  String _shortTitle(String title) => switch (title) {
    'CPU utilization' => 'CPU',
    'Memory usage' => 'Memory',
    'Storage' => 'Storage',
    _ => 'Network',
  };
}

/// Utilization card with a progress bar driven by the metric ratio.
class _GaugeCard extends StatelessWidget {
  const _GaugeCard({required this.metric});

  final ResourceMetric metric;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fill = dark ? c.accent : c.primary;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  metric.title,
                  style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
              ),
              Text(
                metric.value,
                style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            metric.detail,
            style: TextStyle(fontSize: 15.sp, color: c.textSecondary),
          ),
          SizedBox(height: 14.h),
          Skeleton.leaf(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: SizedBox(
                height: 6.h,
                child: Stack(
                  children: [
                    Container(color: c.border),
                    FractionallySizedBox(
                      widthFactor: metric.ratio.clamp(0.0, 1.0),
                      child: Container(color: fill),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
