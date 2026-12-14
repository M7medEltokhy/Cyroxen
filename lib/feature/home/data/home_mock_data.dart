/// Static stand-ins shaped exactly like the mobile-feed payloads from the
/// Cyroxon API reference (dashboard / threats / reports / resources).
/// When the backend goes live these constants are swapped for repository
/// calls; the widgets below consume them through plain Dart records.
library;

class TimelineBin {
  const TimelineBin({required this.alerts, required this.actions});
  final int alerts;
  final int actions;
}

class TimelineEvent {
  const TimelineEvent({
    required this.id,
    required this.time,
    required this.title,
    required this.status,
    required this.detail,
    required this.analysis,
    required this.response,
    required this.reportId,
  });

  final int id;
  final String time; // HH:mm:ss from the feed
  final String title;
  final String status; // active | pending | resolved
  final String detail; // host · description
  final String analysis; // AI/rule verdict line
  final String response; // response action line
  final String reportId;
}

class ResourceMetric {
  const ResourceMetric({
    required this.title,
    required this.value,
    required this.detail,
    required this.ratio,
  });

  final String title; // CPU utilization / Memory usage / ...
  final String value; // 42%
  final String detail; // 8 cores · Normal load
  final double ratio; // 0..1, drives the progress bar
}

class Mitigation {
  const Mitigation({
    required this.time,
    required this.title,
    required this.detail,
    required this.action,
  });

  final String time;
  final String title;
  final String detail;
  final String action;
}

class ReportSummary {
  const ReportSummary({
    required this.id,
    required this.title,
    required this.sentAt,
    required this.recipient,
    required this.checked,
    required this.summary,
  });

  final String id; // RPT-7812
  final String title;
  final String sentAt; // Sent today · 18:45
  final String recipient;
  final bool checked;
  final String summary;
}

class UserSession {
  const UserSession({
    required this.name,
    required this.role,
    required this.active,
    required this.loginAt,
    required this.logoutAt,
    required this.scope,
  });

  final String name;
  final String role;
  final bool active;
  final String loginAt;
  final String logoutAt;
  final String scope;
}

class HomeMockData {
  HomeMockData._();

  static const alertsToday = 31;
  static const actionsToday = 18;

  /// 12 bins × 2h, mirroring GET /api/mobile/dashboard.
  static const bins = <TimelineBin>[
    TimelineBin(alerts: 1, actions: 1),
    TimelineBin(alerts: 2, actions: 1),
    TimelineBin(alerts: 1, actions: 1),
    TimelineBin(alerts: 3, actions: 2),
    TimelineBin(alerts: 2, actions: 1),
    TimelineBin(alerts: 2, actions: 2),
    TimelineBin(alerts: 3, actions: 2),
    TimelineBin(alerts: 2, actions: 1),
    TimelineBin(alerts: 3, actions: 2),
    TimelineBin(alerts: 4, actions: 2),
    TimelineBin(alerts: 2, actions: 2),
    TimelineBin(alerts: 5, actions: 3),
  ];

  /// Latest bin (18–20 UTC) events, shaped like the feed's event list.
  static const timelineEvents = <TimelineEvent>[
    TimelineEvent(
      id: 2931,
      time: '18:42:09',
      title: 'Credential theft indicators',
      status: 'resolved',
      detail: 'FIN-SRV-01 · Credential access prevented.',
      analysis: 'FIN-SRV-01 · Credential access prevented.',
      response: 'Host quarantined · AI Agent',
      reportId: 'RPT-7812',
    ),
    TimelineEvent(
      id: 2930,
      time: '18:34:31',
      title: 'Suspicious PowerShell execution',
      status: 'resolved',
      detail: 'OPS-WS-17 · Encoded command detected.',
      analysis: 'OPS-WS-17 · Encoded command detected.',
      response: 'Process terminated · Sigma Rule',
      reportId: 'RPT-7808',
    ),
    TimelineEvent(
      id: 2929,
      time: '18:21:05',
      title: 'Unexpected outbound traffic',
      status: 'resolved',
      detail: 'HR-WS-08 · Abnormal connection spike.',
      analysis: 'HR-WS-08 · Abnormal connection spike.',
      response: 'Network blocked · IPS',
      reportId: 'RPT-7796',
    ),
  ];

  static const resources = <ResourceMetric>[
    ResourceMetric(
      title: 'CPU utilization',
      value: '42%',
      detail: '8 cores · Normal load',
      ratio: 0.42,
    ),
    ResourceMetric(
      title: 'Memory usage',
      value: '68%',
      detail: '10.9 GB / 16 GB',
      ratio: 0.68,
    ),
    ResourceMetric(
      title: 'Storage',
      value: '76%',
      detail: '380 GB / 500 GB',
      ratio: 0.76,
    ),
    ResourceMetric(
      title: 'Network',
      value: '31%',
      detail: 'Bandwidth · Normal',
      ratio: 0.31,
    ),
  ];

  static const monitoredResources = 4;

  static const mitigations = <Mitigation>[
    Mitigation(
      time: '18:42:09',
      title: 'Credential theft indicators',
      detail: 'FIN-SRV-01 · Credential access prevented.',
      action: 'Action: Host quarantined · AI Agent',
    ),
    Mitigation(
      time: '18:34:31',
      title: 'Suspicious PowerShell execution',
      detail: 'OPS-WS-17 · Encoded command detected.',
      action: 'Action: Process terminated · Sigma Rule',
    ),
    Mitigation(
      time: '18:21:05',
      title: 'Unexpected outbound traffic',
      detail: 'HR-WS-08 · Abnormal connection spike.',
      action: 'Action: Network blocked · IPS',
    ),
  ];

  static const reports = <ReportSummary>[
    ReportSummary(
      id: 'RPT-7812',
      title: 'Credential theft investigation',
      sentAt: 'Sent today · 18:45',
      recipient: 'security@example.com',
      checked: false,
      summary:
          'Credential access indicators on FIN-SRV-01 were blocked. '
          'The host was quarantined by the AI Agent at 18:42:09 UTC.',
    ),
    ReportSummary(
      id: 'RPT-7808',
      title: 'Suspicious PowerShell chain',
      sentAt: 'Sent today · 18:36',
      recipient: 'security@example.com',
      checked: true,
      summary:
          'Encoded PowerShell command detected on OPS-WS-17. '
          'The process tree was terminated by the Sigma Rule engine.',
    ),
    ReportSummary(
      id: 'RPT-7796',
      title: 'Outbound traffic anomaly',
      sentAt: 'Sent today · 18:24',
      recipient: 'security@example.com',
      checked: true,
      summary:
          'Abnormal connection spike on HR-WS-08. '
          'The flow was blocked by the IPS at 18:21:05 UTC.',
    ),
  ];

  static const adminSessionCount = 2;
  static const adminSignedOutCount = 1;

  static const sessions = <UserSession>[
    UserSession(
      name: 'Jordan Doe',
      role: 'SOC Analyst · Tier 2',
      active: true,
      loginAt: 'Login 09:12',
      logoutAt: 'Logout —',
      scope: 'Monitor · Investigate · Respond',
    ),
    UserSession(
      name: 'Maya Chen',
      role: 'SOC Analyst · Tier 1',
      active: true,
      loginAt: 'Login 10:04',
      logoutAt: 'Logout —',
      scope: 'Monitor · View alerts',
    ),
    UserSession(
      name: 'Sam Wilson',
      role: 'SOC Analyst · Tier 1',
      active: false,
      loginAt: 'Login 08:51',
      logoutAt: 'Logout 17:22',
      scope: 'Monitor',
    ),
  ];
}
