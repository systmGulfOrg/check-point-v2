import 'package:check_point_v2/core/core.dart';
import '../apis/attendance_points_api_service.dart';
import '../models/points_summary_model.dart';
import '../models/points_history_model.dart';
import '../models/points_exchange_model.dart';
import '../models/points_badge_model.dart';
import '../models/points_leaderboard_model.dart';
import '../models/admin_points_employee_model.dart';
import '../models/admin_points_settings_model.dart';
import 'attendance_points_repo.dart';

class AttendancePointsRepoImpl implements AttendancePointsRepo {
  AttendancePointsRepoImpl({required this.api});

  final AttendancePointsApiService api;

  @override
  Future<ApiResult<PointsSummaryModel>> getPointsSummary({
    String? employeeId,
  }) async {
    try {
      final response = await api.getPointsSummary(employeeId: employeeId);
      final model = response.value ?? const PointsSummaryModel();
      return ApiResult.success(model);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<PointsHistoryItemModel>>> getPointsHistory({
    String? employeeId,
    String? type,
    String? status,
    int page = 1,
    int limit = 30,
  }) async {
    try {
      final response = await api.getPointsHistory(
        employeeId: employeeId,
        type: type,
        status: status,
        page: page,
        limit: limit,
      );
      return ApiResult.success(response.value?.items ?? const []);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<PointsExchangeResultModel>> exchangePoints(
    PointsExchangeRequestBody body,
  ) async {
    try {
      final response = await api.exchangePoints(body.toJson());
      if (response.value != null) {
        return ApiResult.success(response.value!);
      }
      return ApiResult.failure(
        ApiFailureMapper.fromMessages(
          response.errors,
          fallbackMessageKey: 'points.exchangeFailed',
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<PointsBadgeItemModel>>> getBadges({
    String? employeeId,
  }) async {
    try {
      final response = await api.getBadges(employeeId: employeeId);
      return ApiResult.success(response.value);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<PointsLeaderboardEntryModel>>> getLeaderboard({
    String scope = 'company',
  }) async {
    try {
      final response = await api.getLeaderboard(scope: scope);
      final filtered = response.value.where((e) {
        final name = e.name.toLowerCase().trim();
        return name != 'demo administrator' && name != 'admin';
      }).toList();
      return ApiResult.success(filtered);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<AdminPointsEmployeesPageModel>> getAdminPointsEmployees({
    String? departmentId,
    String? search,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final response = await api.getAdminPointsEmployees(
        departmentId: departmentId,
        search: search?.trim().isEmpty == true ? null : search?.trim(),
        page: page,
        limit: limit,
      );
      final raw = response.value ?? const AdminPointsEmployeesPageModel();
      final filteredItems = raw.items.where((e) {
        final name = e.name?.toLowerCase().trim() ?? '';
        final code = e.employeeCode?.toLowerCase().trim() ?? '';
        return name != 'demo administrator' &&
            name != 'admin' &&
            code != 'emp-0001';
      }).toList();
      return ApiResult.success(raw.copyWith(items: filteredItems));
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<AdminPointsSettingsModel>> getAdminPointsSettings() async {
    try {
      final response = await api.getAdminPointsSettings();
      return ApiResult.success(
        response.value ?? const AdminPointsSettingsModel(),
      );
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<AdminPointsSettingsModel>> updateAdminPointsSettings(
    AdminPointsSettingsModel settings,
  ) async {
    try {
      final response = await api.updateAdminPointsSettings(settings.toJson());
      if (response.value != null) {
        return ApiResult.success(response.value!);
      }
      return ApiResult.failure(
        ApiFailureMapper.fromMessages(
          response.errors,
          fallbackMessageKey: 'points.admin.settingsFailed',
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<int>> recalculatePointsRange({
    String? employeeId,
    String? from,
    String? to,
  }) async {
    try {
      final response = await api.recalculatePointsRange(<String, dynamic>{
        if (employeeId != null && employeeId.isNotEmpty)
          'employeeId': employeeId,
        if (from != null && from.isNotEmpty) 'from': from,
        if (to != null && to.isNotEmpty) 'to': to,
      });
      if (response is Map<String, dynamic>) {
        final value = response['value'];
        if (value is Map<String, dynamic>) {
          return ApiResult.success(
            (value['processedDays'] as num?)?.toInt() ?? 0,
          );
        }
      }
      return const ApiResult.success(0);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<void>> cancelPoint({
    required String pointId,
    required String reason,
  }) async {
    try {
      await api.cancelPoint(pointId, <String, dynamic>{'reason': reason});
      return const ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }
}
