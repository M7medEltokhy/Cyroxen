/// Endpoints of the Cyrexon Mobile API (`Test/Controllers/MobileController.cs`).
///
/// All live under `{host}/api/mobile`. These are raw JSON payloads — unlike
/// `/api/auth/*` they are NOT wrapped in the {success, message, data} envelope.
abstract final class MobileEndpoints {
  static const login = '/api/mobile/auth/login';
  static const dashboard = '/api/mobile/dashboard';
  static const threats = '/api/mobile/threats';
  static const reports = '/api/mobile/reports';
  static const resources = '/api/mobile/resources';
  static const quarantinePath = '/api/mobile/threats/{logId}/quarantine';

  static String quarantine(int logId) => '/api/mobile/threats/$logId/quarantine';
}
