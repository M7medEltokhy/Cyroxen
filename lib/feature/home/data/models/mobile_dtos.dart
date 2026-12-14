/// Data transfer objects for the Cyrexon Mobile API.
///
/// Shapes mirror Mobile_API_Responses.json exactly. Hand-written fromJson
/// (no codegen) keeps this layer small; all fields are nullable-tolerant
/// because the backend returns empty/default values when there is no data.
library;

class MobileLoginRequest {
  const MobileLoginRequest({required this.username, required this.password});

  final String username;
  final String password;

  Map<String, dynamic> toJson() => {'username': username, 'password': password};
}

class MobileLoginResponse {
  const MobileLoginResponse({required this.token, required this.username});

  final String token;
  final String username;

  factory MobileLoginResponse.fromJson(Map<String, dynamic> json) =>
      MobileLoginResponse(
        token: json['token'] as String? ?? '',
        username: json['username'] as String? ?? '',
      );
}

class DashboardDto {
  const DashboardDto({
    required this.alertsToday,
    required this.actionsToday,
    required this.timelineWindow,
    required this.bins,
    required this.events,
  });

  final int alertsToday;
  final int actionsToday;

  /// Window label, e.g. "10-10 UTC" or "no data".
  final String timelineWindow;
  final List<DashboardBinDto> bins;
  final List<DashboardEventDto> events;

  factory DashboardDto.fromJson(Map<String, dynamic> json) => DashboardDto(
    alertsToday: (json['alertsToday'] as num?)?.toInt() ?? 0,
    actionsToday: (json['actionsToday'] as num?)?.toInt() ?? 0,
    timelineWindow: json['timelineWindow'] as String? ?? 'no data',
    bins:
        (json['bins'] as List<dynamic>? ?? const [])
            .map(
              (e) =>
                  DashboardBinDto.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
    events:
        (json['events'] as List<dynamic>? ?? const [])
            .map(
              (e) => DashboardEventDto.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
  );
}

class DashboardBinDto {
  const DashboardBinDto({
    required this.hourLabel,
    required this.alerts,
    required this.actions,
  });

  final String hourLabel;
  final int alerts;
  final int actions;

  factory DashboardBinDto.fromJson(Map<String, dynamic> json) =>
      DashboardBinDto(
        hourLabel: json['hourLabel'] as String? ?? '',
        alerts: (json['alerts'] as num?)?.toInt() ?? 0,
        actions: (json['actions'] as num?)?.toInt() ?? 0,
      );
}

class DashboardEventDto {
  const DashboardEventDto({
    required this.time,
    required this.title,
    required this.status,
    required this.detail,
    required this.action,
  });

  /// HH:mm:ss UTC, or null from the API when the timestamp is empty.
  final String? time;
  final String title;

  /// active | pending | resolved
  final String status;

  /// hostname · event
  final String detail;
  final String action;

  factory DashboardEventDto.fromJson(Map<String, dynamic> json) =>
      DashboardEventDto(
        time: json['time'] as String?,
        title: json['title'] as String? ?? '',
        status: json['status'] as String? ?? 'active',
        detail: json['detail'] as String? ?? '',
        action: json['action'] as String? ?? '',
      );
}

class ThreatDto {
  const ThreatDto({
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

  /// HH:mm:ss UTC, or null.
  final String? detectedAt;
  final String aiLabel;

  factory ThreatDto.fromJson(Map<String, dynamic> json) => ThreatDto(
    logId: (json['logId'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? '',
    host: json['host'] as String? ?? 'unknown',
    severity: json['severity'] as String? ?? 'medium',
    handled: json['handled'] as bool? ?? false,
    detectedAt: json['detectedAt'] as String?,
    aiLabel: json['aiLabel'] as String? ?? 'SOC analysis',
  );
}

class QuarantineRequest {
  const QuarantineRequest({required this.quarantine});

  final bool quarantine;

  Map<String, dynamic> toJson() => {'quarantine': quarantine};
}

class QuarantineResponseDto {
  const QuarantineResponseDto({
    required this.logId,
    required this.handled,
    required this.analystStatus,
  });

  final int logId;
  final bool handled;

  /// resolved | open
  final String analystStatus;

  factory QuarantineResponseDto.fromJson(Map<String, dynamic> json) =>
      QuarantineResponseDto(
        logId: (json['logId'] as num?)?.toInt() ?? 0,
        handled: json['handled'] as bool? ?? false,
        analystStatus: json['analystStatus'] as String? ?? 'open',
      );
}

class ReportDto {
  const ReportDto({required this.title, required this.range, required this.alerts});

  final String title;
  final String range;
  final int alerts;

  factory ReportDto.fromJson(Map<String, dynamic> json) => ReportDto(
    title: json['title'] as String? ?? '',
    range: json['range'] as String? ?? '',
    alerts: (json['alerts'] as num?)?.toInt() ?? 0,
  );
}

class ResourcesDto {
  const ResourcesDto({
    required this.operationalServices,
    required this.monitoredResources,
    required this.metrics,
  });

  final int operationalServices;
  final int monitoredResources;
  final List<ResourceMetricDto> metrics;

  factory ResourcesDto.fromJson(Map<String, dynamic> json) => ResourcesDto(
    operationalServices: (json['operationalServices'] as num?)?.toInt() ?? 0,
    monitoredResources: (json['monitoredResources'] as num?)?.toInt() ?? 0,
    metrics:
        (json['metrics'] as List<dynamic>? ?? const [])
            .map(
              (e) => ResourceMetricDto.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
  );
}

class ResourceMetricDto {
  const ResourceMetricDto({
    required this.title,
    required this.value,
    required this.ratio,
    required this.detail,
  });

  final String title;
  final String value;
  final double ratio;
  final String detail;

  factory ResourceMetricDto.fromJson(Map<String, dynamic> json) =>
      ResourceMetricDto(
        title: json['title'] as String? ?? '',
        value: json['value'] as String? ?? '0%',
        ratio: (json['ratio'] as num?)?.toDouble() ?? 0,
        detail: json['detail'] as String? ?? '',
      );
}
