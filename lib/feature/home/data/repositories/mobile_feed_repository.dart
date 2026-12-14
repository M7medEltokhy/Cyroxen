import '../home_mock_data.dart';

/// Feed result wrappers consumed by the home tabs. The underlying model

class DashboardFeed {
  const DashboardFeed({
    required this.alertsToday,
    required this.actionsToday,
    required this.windowLabel,
    required this.bins,
    required this.events,
  });

  final int alertsToday;
  final int actionsToday;

  /// "10-10 UTC" or "no data".
  final String windowLabel;
  final List<TimelineBin> bins;
  final List<TimelineEvent> events;
}

class ResourceFeed {
  const ResourceFeed({
    required this.operationalServices,
    required this.monitoredResources,
    required this.metrics,
  });

  final int operationalServices;
  final int monitoredResources;
  final List<ResourceMetric> metrics;
}

/// One alert from `GET /api/mobile/threats`. [logId] feeds the quarantine
/// endpoint; the rest maps 1:1 onto the Mitigated tab cards.
class Threat {
  const Threat({
    required this.logId,
    required this.title,
    required this.host,
    required this.severity,
    required this.handled,
    required this.detectedAt,
    required this.aiLabel,
  });

  final int logId;
  final String title;
  final String host;

  /// critical | high | medium
  final String severity;
  final bool handled;

  /// HH:mm:ss UTC or null.
  final String? detectedAt;
  final String aiLabel;
}

/// Contract for everything the home shell displays.
///
/// Implementations never throw for transport failures: while the backend
/// is not hosted yet they fall back to [HomeMockData], so the UI always has
/// data. Once the backend is up, real payloads flow through unchanged.
abstract interface class MobileFeedRepository {
  Future<DashboardFeed> dashboard();
  Future<List<Threat>> threats({int limit});
  Future<void> setQuarantine(int logId, {required bool quarantine});
  Future<List<ReportSummary>> reports();
  Future<ResourceFeed> resources();
}
