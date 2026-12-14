import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../data/home_mock_data.dart';
import '../../data/repositories/mobile_feed_repository.dart';

/// Everything the home tabs display, in one immutable snapshot.
class HomeFeed {
  const HomeFeed({
    required this.dashboard,
    required this.threats,
    required this.reports,
    required this.resources,
  });

  final DashboardFeed dashboard;
  final List<Threat> threats;
  final List<ReportSummary> reports;
  final ResourceFeed resources;
}

class HomeFeedState {
  const HomeFeedState({
    required this.feed,
    required this.loading,
    this.quarantiningLogId,
  });

  /// Seeded with mock data so tabs never render an empty frame — the
  /// repository keeps returning mock data until the backend is reachable,
  /// so the seed also matches what a failed refresh would show.
  factory HomeFeedState.seeded() => HomeFeedState(
    feed: HomeFeed(
      dashboard: DashboardFeed(
        alertsToday: HomeMockData.alertsToday,
        actionsToday: HomeMockData.actionsToday,
        windowLabel: 'no data',
        bins: HomeMockData.bins,
        events: HomeMockData.timelineEvents,
      ),
      threats: [
        for (final m in HomeMockData.mitigations)
          Threat(
            logId: 0,
            title: m.title,
            host: m.detail.split(' · ').first,
            severity: 'medium',
            handled: true,
            detectedAt: m.time,
            aiLabel: m.detail.split(' · ').length > 1
                ? m.detail.split(' · ').last
                : 'SOC analysis',
          ),
      ],
      reports: HomeMockData.reports,
      resources: ResourceFeed(
        operationalServices: HomeMockData.monitoredResources,
        monitoredResources: HomeMockData.monitoredResources,
        metrics: HomeMockData.resources,
      ),
    ),
    loading: false,
  );

  final HomeFeed feed;
  final bool loading;
  final int? quarantiningLogId;

  HomeFeedState copyWith({
    HomeFeed? feed,
    bool? loading,
    int? quarantiningLogId,
    bool clearQuarantining = false,
  }) => HomeFeedState(
    feed: feed ?? this.feed,
    loading: loading ?? this.loading,
    quarantiningLogId: clearQuarantining
        ? null
        : (quarantiningLogId ?? this.quarantiningLogId),
  );
}

/// Loads the mobile feed once per app session and serves it to every tab.
///
/// The repository falls back to mock data while the backend is not hosted,
/// so this cubit always produces a usable state. Call [load] again (pull to
/// refresh, quarantine side effects) to re-fetch.
@lazySingleton
class HomeFeedCubit extends Cubit<HomeFeedState> {
  HomeFeedCubit(this._repository) : super(HomeFeedState.seeded());

  final MobileFeedRepository _repository;

  Future<void> load() async {
    if (state.loading) return;
    emit(state.copyWith(loading: true));
    final (dashboard, threats, reports, resources) = await (
      _repository.dashboard(),
      _repository.threats(),
      _repository.reports(),
      _repository.resources(),
    ).wait;
    if (isClosed) return;
    emit(
      state.copyWith(
        feed: HomeFeed(
          dashboard: dashboard,
          threats: threats,
          reports: reports,
          resources: resources,
        ),
        loading: false,
      ),
    );
  }

  /// Quarantine (true) or release (false) the host behind [logId], then
  /// refresh the feed. No-op in mock mode (mock threats carry logId 0).
  Future<bool> setQuarantine(int logId, {required bool quarantine}) async {
    if (logId <= 0 || state.quarantiningLogId != null) return false;
    emit(state.copyWith(quarantiningLogId: logId));
    try {
      await _repository.setQuarantine(logId, quarantine: quarantine);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(clearQuarantining: true));
      return false;
    }
    if (isClosed) return true;
    emit(state.copyWith(clearQuarantining: true));
    await load();
    return true;
  }
}
