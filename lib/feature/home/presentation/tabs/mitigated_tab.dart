import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../src/core/theme/app_colors.dart';
import '../../../../src/core/widgets/custom_snack_bar.dart';
import '../../../../src/core/widgets/empty_state_view.dart';
import '../../../../src/core/widgets/themed_scaffold.dart';
import '../../../../src/core/widgets/ui_kit.dart';
import '../controller/home_feed_cubit.dart';
import '../widgets/cards.dart';

/// "Mitigated threats" — the Mitigated tab.
class MitigatedTab extends StatelessWidget {
  const MitigatedTab({super.key});

  Future<void> _toggleQuarantine(
    BuildContext context, {
    required int logId,
    required bool quarantine,
  }) async {
    final ok = await context.read<HomeFeedCubit>().setQuarantine(
      logId,
      quarantine: quarantine,
    );
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          customSnackBar('Could not update host quarantine status.'),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final state = context.watch<HomeFeedCubit>().state;
    final feed = state.feed;

    if (!state.loading && feed.threats.isEmpty) {
      return ThemedScaffold(
        body: EmptyStateView(
          title: 'No threats recorded',
          message:
              'All monitored endpoints are clear. Detections from the last 24 hours will appear here.',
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
                title: 'Mitigated threats',
                subtitle: 'Resolved detections and response history',
              ),
              SizedBox(height: 20.h),
              Skeletonizer(
                enabled: state.loading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SummaryCard(
                      title: '${feed.dashboard.actionsToday} actions completed',
                      subtitle:
                          'Today · ${feed.threats.length} recent mitigations shown',
                    ),
                    SizedBox(height: 16.h),
                    for (final t in feed.threats) ...[
                      EventCard(
                        time: t.detectedAt ?? '--:--:--',
                        title: t.title,
                        status: t.handled ? 'resolved' : 'active',
                        detail: '${t.host} · ${t.aiLabel}',
                        action: t.handled
                            ? 'Action: Host quarantined · Analyst'
                            : 'Action: Triage queued · AI Agent',
                        footer: t.logId > 0
                            ? Align(
                                alignment: Alignment.centerRight,
                                child: _QuarantineButton(
                                  handled: t.handled,
                                  busy: state.quarantiningLogId == t.logId,
                                  disabled: state.quarantiningLogId != null,
                                  colors: c,
                                  onPressed: () => _toggleQuarantine(
                                    context,
                                    logId: t.logId,
                                    quarantine: !t.handled,
                                  ),
                                ),
                              )
                            : null,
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

class _QuarantineButton extends StatelessWidget {
  const _QuarantineButton({
    required this.handled,
    required this.busy,
    required this.disabled,
    required this.colors,
    required this.onPressed,
  });

  final bool handled;
  final bool busy;
  final bool disabled;
  final AppColors colors;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tint = handled ? colors.textSecondary : colors.accent;
    return SizedBox(
      height: 36.h,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: tint,
          side: BorderSide(color: tint.withValues(alpha: 0.6)),
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        onPressed: disabled ? null : onPressed,
        child: busy
            ? SizedBox.square(
                dimension: 14.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2.r,
                  color: tint,
                ),
              )
            : Text(
                handled ? 'Release host' : 'Quarantine host',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}
