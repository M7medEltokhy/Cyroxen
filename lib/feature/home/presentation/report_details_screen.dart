import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../src/core/theme/app_colors.dart';
import '../../../src/core/widgets/buttons.dart';
import '../../../src/core/widgets/themed_scaffold.dart';
import '../../../src/core/widgets/ui_kit.dart';
import 'controller/home_feed_cubit.dart';
import '../data/home_mock_data.dart';

/// "Report details" — investigation summary and email delivery.
@RoutePage()
class ReportDetailsScreen extends StatelessWidget {
  const ReportDetailsScreen({@PathParam() required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final feedState = context.watch<HomeFeedCubit>().state;
    final reports = feedState.feed.reports;
    ReportSummary report = reports.firstOrNull ?? HomeMockData.reports.first;
    for (final r in reports) {
      if (r.id == id) {
        report = r;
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
                          title: 'Report details',
                          subtitle: 'Investigation summary and email delivery.',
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
                              InfoRow(label: 'Report ID', value: report.id),
                              InfoRow(label: 'Report', value: report.title),
                              InfoRow(
                                label: 'Email sent',
                                value:
                                    '${report.sentAt.replaceFirst('Sent today · ', 'Today · ')} UTC',
                              ),
                              InfoRow(
                                label: 'Review status',
                                value:
                                    report.checked ? 'Checked' : 'Not Checked',
                                valueColor:
                                    report.checked ? c.low : c.secondary,
                              ),
                              InfoRow(
                                label: 'Recipient',
                                value: report.recipient,
                              ),
                              InfoRow(
                                label: 'Summary',
                                value: report.summary,
                                multiline: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: GhostButton(
                  label: 'Back to reports',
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
