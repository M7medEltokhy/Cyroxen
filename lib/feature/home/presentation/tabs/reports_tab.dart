import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../src/core/navigation/app_router.dart';
import '../../../../src/core/widgets/empty_state_view.dart';
import '../../../../src/core/widgets/themed_scaffold.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../controller/home_feed_cubit.dart';
import '../widgets/cards.dart';

/// "Reports" — the Reports tab.
class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeFeedCubit>().state;
    final reports = state.feed.reports;
    if (!state.loading && reports.isEmpty) {
      return ThemedScaffold(
        body: EmptyStateView(
          title: 'No reports yet',
          message:
              'Security summaries and email delivery records will appear here once logs are available.',
          onRefresh: () => context.read<HomeFeedCubit>().load(),
        ),
      );
    }
    final unchecked = reports.where((r) => !r.checked).length;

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
                title: 'Reports',
                subtitle: 'Email delivery and review status',
              ),
              SizedBox(height: 20.h),
              Skeletonizer(
                enabled: state.loading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SummaryCard(
                      title: '${reports.length} sent',
                      trailing: '$unchecked Not Checked',
                      subtitle: 'Reports are mapped to sent email records.',
                    ),
                    SizedBox(height: 16.h),
                    for (final report in reports) ...[
                      ReportCard(
                        report: report,
                        onTap: () => context.router.push(
                          ReportDetailsRoute(id: report.id),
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
