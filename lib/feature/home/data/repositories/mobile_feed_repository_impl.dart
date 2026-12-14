import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../data_sources/mobile_api_service.dart';
import '../models/mobile_dtos.dart' as dtos;
import '../home_mock_data.dart';
import 'mobile_feed_repository.dart';

/// Real-first implementation of [MobileFeedRepository].
///
/// Every call hits `{host}/api/mobile/...`; on ANY transport failure
/// (backend not hosted yet, device offline, 5xx) it falls back to
/// [HomeMockData] so the app keeps working today and switches to live
/// data automatically the moment the backend is reachable. No code change
/// is needed on deploy day.
@LazySingleton(as: MobileFeedRepository)
class MobileFeedRepositoryImpl implements MobileFeedRepository {
  MobileFeedRepositoryImpl(this._api);

  final MobileApiService _api;

  @override
  Future<DashboardFeed> dashboard() async {
    try {
      return _mapDashboard(await _api.dashboard());
    } catch (e, s) {
      _log('dashboard', e, s);
      return DashboardFeed(
        alertsToday: HomeMockData.alertsToday,
        actionsToday: HomeMockData.actionsToday,
        windowLabel: 'no data',
        bins: HomeMockData.bins,
        events: HomeMockData.timelineEvents,
      );
    }
  }

  @override
  Future<List<Threat>> threats({int limit = 20}) async {
    try {
      return [
        for (final dto in await _api.threats(limit: limit)) _mapThreat(dto),
      ];
    } catch (e, s) {
      _log('threats', e, s);
      return [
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
      ];
    }
  }

  @override
  Future<void> setQuarantine(int logId, {required bool quarantine}) async {
    await _api.quarantine(
      logId: logId,
      request: dtos.QuarantineRequest(quarantine: quarantine),
    );
    // Intentionally NOT caught: the caller needs to know a real quarantine
    // failed. (Mock mode never reaches here because Threat.logId == 0.)
  }

  @override
  Future<List<ReportSummary>> reports() async {
    try {
      final dtos = await _api.reports();
      return [
        for (var i = 0; i < dtos.length; i++)
          ReportSummary(
            // The API returns 4 fixed reports with no id; synthesise stable
            // ids so the details route keeps working.
            id: 'RPT-${i + 1}',
            title: dtos[i].title,
            sentAt: dtos[i].range,
            recipient: 'SOC distribution',
            checked: true,
            summary: '${dtos[i].alerts} alerts in range',
          ),
      ];
    } catch (e, s) {
      _log('reports', e, s);
      return HomeMockData.reports;
    }
  }

  @override
  Future<ResourceFeed> resources() async {
    try {
      final dto = await _api.resources();
      return ResourceFeed(
        operationalServices: dto.operationalServices,
        monitoredResources: dto.monitoredResources,
        metrics: [
          for (final m in dto.metrics)
            ResourceMetric(
              title: m.title,
              value: m.value,
              detail: m.detail,
              ratio: m.ratio,
            ),
        ],
      );
    } catch (e, s) {
      _log('resources', e, s);
      return ResourceFeed(
        operationalServices: HomeMockData.monitoredResources,
        monitoredResources: HomeMockData.monitoredResources,
        metrics: HomeMockData.resources,
      );
    }
  }

  DashboardFeed _mapDashboard(dtos.DashboardDto dto) => DashboardFeed(
    alertsToday: dto.alertsToday,
    actionsToday: dto.actionsToday,
    windowLabel: dto.timelineWindow,
    bins: [
      for (final bin in dto.bins)
        TimelineBin(alerts: bin.alerts, actions: bin.actions),
    ],
    events: [
      for (var i = 0; i < dto.events.length; i++)
        _mapEvent(dto.events[i], index: i),
    ],
  );

  TimelineEvent _mapEvent(dtos.DashboardEventDto e, {required int index}) {
    // "Action: Rule-backed triage · AI Agent" → "Rule-backed triage · AI Agent"
    final actionLine = e.action.replaceFirst(RegExp(r'^Action:\s*'), '');
    return TimelineEvent(
      // Synthetic id: dashboard events carry no id from the API.
      id: index + 1,
      time: e.time ?? '--:--:--',
      title: e.title,
      status: e.status,
      detail: e.detail,
      analysis: actionLine,
      response: e.action,
      // First report in the fixed /reports order is the daily summary.
      reportId: 'RPT-1',
    );
  }

  Threat _mapThreat(dtos.ThreatDto dto) => Threat(
    logId: dto.logId,
    title: dto.title,
    host: dto.host,
    severity: dto.severity,
    handled: dto.handled,
    detectedAt: dto.detectedAt,
    aiLabel: dto.aiLabel,
  );

  void _log(String endpoint, Object e, StackTrace s) {
    if (kDebugMode) {
      debugPrint('[mobile-api] $endpoint failed → mock fallback: $e\n$s');
    }
  }
}
