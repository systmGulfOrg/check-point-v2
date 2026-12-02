import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:check_point_v2/core/core.dart';
import '../models/points_summary_model.dart';
import '../models/points_history_model.dart';
import '../models/points_exchange_model.dart';
import '../models/points_badge_model.dart';
import '../models/points_leaderboard_model.dart';
import '../models/admin_points_employee_model.dart';
import '../models/admin_points_settings_model.dart';

part 'attendance_points_api_service.g.dart';

@RestApi()
abstract class AttendancePointsApiService {
  factory AttendancePointsApiService(Dio dio, {String? baseUrl}) =
      _AttendancePointsApiService;

  @GET(ApiConstants.pointsSummary)
  Future<PointsSummaryResponseModel> getPointsSummary({
    @Query('employeeId') String? employeeId,
  });

  @GET(ApiConstants.pointsHistory)
  Future<PointsHistoryResponseModel> getPointsHistory({
    @Query('employeeId') String? employeeId,
    @Query('type') String? type,
    @Query('status') String? status,
    @Query('page') int page = 1,
    @Query('limit') int limit = 30,
  });

  @POST(ApiConstants.pointsExchange)
  Future<PointsExchangeResponseModel> exchangePoints(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.pointsBadges)
  Future<PointsBadgesResponseModel> getBadges({
    @Query('employeeId') String? employeeId,
  });

  @GET(ApiConstants.pointsLeaderboard)
  Future<PointsLeaderboardResponseModel> getLeaderboard({
    @Query('scope') String scope = 'company',
  });

  @GET(ApiConstants.adminPointsEmployees)
  Future<AdminPointsEmployeesResponseModel> getAdminPointsEmployees({
    @Query('departmentId') String? departmentId,
    @Query('search') String? search,
    @Query('page') int page = 1,
    @Query('limit') int limit = 50,
  });

  @GET(ApiConstants.adminPointsSettings)
  Future<AdminPointsSettingsResponseModel> getAdminPointsSettings();

  @PUT(ApiConstants.adminPointsSettings)
  Future<AdminPointsSettingsResponseModel> updateAdminPointsSettings(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.adminPointsRecalculateRange)
  Future<dynamic> recalculatePointsRange(@Body() Map<String, dynamic> body);

  @POST('/api/v2/admin/points/{id}/cancel')
  Future<dynamic> cancelPoint(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );
}
