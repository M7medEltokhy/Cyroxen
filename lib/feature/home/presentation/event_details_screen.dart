import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../src/core/navigation/app_router.dart';
import '../../../src/core/theme/app_colors.dart';
import '../../../src/core/widgets/buttons.dart';
import '../../../src/core/widgets/themed_scaffold.dart';
import '../../../src/core/widgets/ui_kit.dart';
import 'controller/home_feed_cubit.dart';
import '../data/home_mock_data.dart';

/// "Event details" — analysis and response for one timeline event.
/// The id is the log id from the feed; details come from the same record.
@RoutePage()
class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({@PathParam() required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final feedState = context.watch<HomeFeedCubit>().state;
    final events = feedState.feed.dashboard.events;
    TimelineEvent event = events.firstOrNull ?? HomeMockData.timelineEvents.first;
    for (final e in events) {
      if (e.id == id) {
        event = e;
        break;
      }
    }

    return ThemedScaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 4.w),
                        child: const PageHeader(
                          title: 'Event details',
                          subtitle: 'Analysis and response for the selected event.',
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Skeletonizer(
                        enabled: feedState.loading,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              InfoRow(label: 'Event', value: event.title),
                              InfoRow(
                                label: 'Timestamp',
                                value: 'Today · ${event.time} UTC',
                              ),
                              InfoRow(
                                label: 'Analysis',
                                value: event.analysis,
                              ),
                              InfoRow(
                                label: 'Response',
                                value: event.response,
                              ),
                              InfoRow(
                                label: 'Status',
                                value: event.status == 'resolved'
                                    ? 'RESOLVED'
                                    : 'ACTIVE',
                                valueColor:
                                    event.status == 'resolved' ? c.low : c.accent,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      AccentButton(
                        label: 'View related report',
                        onPressed:
                            () => context.router.push(
                              ReportDetailsRoute(id: event.reportId),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: GhostButton(
                  label: 'Back',
                  height: 62.h,
                  onPressed: () => context.router.maybePop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
