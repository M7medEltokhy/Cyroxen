import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../src/core/api/endpoints/mobile_endpoints.dart';
import '../models/mobile_dtos.dart';

part 'mobile_api_service.g.dart';

/// Retrofit client for the Cyrexon Mobile API (`{host}/api/mobile`).
///
/// Raw JSON payloads — no {success, data} envelope. All GETs return 200 with
/// empty/default values when there is no data.
@RestApi()
abstract class MobileApiService {
  factory MobileApiService(Dio dio, {String baseUrl}) = _MobileApiService;

  /// Analyst login. Returns a fixed demo token for the app session.
  /// 401 → {"error": "Invalid username or password."}
  @POST(MobileEndpoints.login)
  Future<MobileLoginResponse> login({
    @Body() required MobileLoginRequest request,
  });

  /// Overview for the Events tab: today's counters, a 12-bin (2h each)
  /// timeline over the last 24h, and the latest 5 alerts.
  @GET(MobileEndpoints.dashboard)
  Future<DashboardDto> dashboard();

  /// Threat list for the Mitigate tab, latest alerts in the last 24h.
  @GET(MobileEndpoints.threats)
  Future<List<ThreatDto>> threats({@Query('limit') int? limit});

  /// Quarantine (true → analystStatus=resolved) or release (false → open)
  /// the host of a log. Broadcasts SignalR `logUpdated`.
  @POST(MobileEndpoints.quarantinePath)
  Future<QuarantineResponseDto> quarantine({
    @Path('logId') required int logId,
    @Body() required QuarantineRequest request,
  });

  /// Exactly 4 reports in fixed order (or [] when there is no data).
  @GET(MobileEndpoints.reports)
  Future<List<ReportDto>> reports();

  /// Backend container metrics + monitored services count.
  @GET(MobileEndpoints.resources)
  Future<ResourcesDto> resources();
}
