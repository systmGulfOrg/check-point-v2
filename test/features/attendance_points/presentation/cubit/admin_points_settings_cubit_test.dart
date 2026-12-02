import 'package:check_point_v2/core/network/api_failure.dart';
import 'package:check_point_v2/core/network/api_result.dart';
import 'package:check_point_v2/features/attendance_points/data/models/admin_points_employee_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/admin_points_settings_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_badge_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_exchange_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_history_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_leaderboard_model.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_summary_model.dart';
import 'package:check_point_v2/features/attendance_points/data/repos/attendance_points_repo.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/admin_points_settings_cubit.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/admin_points_settings_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePointsRepo implements AttendancePointsRepo {
  ApiResult<AdminPointsSettingsModel> loadResult = const ApiResult.success(
    AdminPointsSettingsModel(),
  );
  ApiResult<AdminPointsSettingsModel> saveResult = const ApiResult.success(
    AdminPointsSettingsModel(),
  );
  ApiResult<int> reconcileResult = const ApiResult.success(0);

  @override
  Future<ApiResult<AdminPointsSettingsModel>> getAdminPointsSettings() async =>
      loadResult;

  @override
  Future<ApiResult<AdminPointsSettingsModel>> updateAdminPointsSettings(
    AdminPointsSettingsModel settings,
  ) async => saveResult;

  @override
  Future<ApiResult<int>> recalculatePointsRange({
    String? employeeId,
    String? from,
    String? to,
  }) async => reconcileResult;

  @override
  Future<ApiResult<void>> cancelPoint({
    required String pointId,
    required String reason,
  }) async => const ApiResult.success(null);

  @override
  Future<ApiResult<PointsExchangeResultModel>> exchangePoints(
    PointsExchangeRequestBody body,
  ) => throw UnimplementedError();

  @override
  Future<ApiResult<AdminPointsEmployeesPageModel>> getAdminPointsEmployees({
    String? departmentId,
    String? search,
    int page = 1,
    int limit = 50,
  }) => throw UnimplementedError();

  @override
  Future<ApiResult<List<PointsBadgeItemModel>>> getBadges({
    String? employeeId,
  }) => throw UnimplementedError();

  @override
  Future<ApiResult<List<PointsLeaderboardEntryModel>>> getLeaderboard({
    String scope = 'company',
  }) => throw UnimplementedError();

  @override
  Future<ApiResult<List<PointsHistoryItemModel>>> getPointsHistory({
    String? employeeId,
    String? type,
    String? status,
    int page = 1,
    int limit = 30,
  }) => throw UnimplementedError();

  @override
  Future<ApiResult<PointsSummaryModel>> getPointsSummary({
    String? employeeId,
  }) => throw UnimplementedError();
}

void main() {
  const sampleSettings = AdminPointsSettingsModel(
    graceMinutes: 15,
    greenStep: 10,
    dailyGreenCap: 8,
  );

  group('AdminPointsSettingsCubit', () {
    test('load emits loaded when repo succeeds', () async {
      final repo = _FakePointsRepo()
        ..loadResult = const ApiResult.success(sampleSettings);
      final cubit = AdminPointsSettingsCubit(pointsRepo: repo);

      await cubit.load();

      expect(
        cubit.state,
        const AdminPointsSettingsState.loaded(sampleSettings),
      );
      expect(cubit.currentSettings, sampleSettings);
      await cubit.close();
    });

    test('load emits error when repo fails', () async {
      final repo = _FakePointsRepo()
        ..loadResult = const ApiResult.failure(
          ApiFailure(messageKey: 'errors.network'),
        );
      final cubit = AdminPointsSettingsCubit(pointsRepo: repo);

      await cubit.load();

      expect(
        cubit.state,
        const AdminPointsSettingsState.error('errors.network'),
      );
      await cubit.close();
    });

    test('save emits saved and returns null when repo succeeds', () async {
      final repo = _FakePointsRepo()
        ..saveResult = const ApiResult.success(sampleSettings);
      final cubit = AdminPointsSettingsCubit(pointsRepo: repo);

      final err = await cubit.save(sampleSettings);

      expect(err, isNull);
      expect(cubit.state, const AdminPointsSettingsState.saved(sampleSettings));
      await cubit.close();
    });

    test('reconcileAll returns processedDays on success', () async {
      final repo = _FakePointsRepo()
        ..reconcileResult = const ApiResult.success(14);
      final cubit = AdminPointsSettingsCubit(pointsRepo: repo);

      final res = await cubit.reconcileAll();

      expect(res.processedDays, 14);
      expect(res.errorKey, isNull);
      await cubit.close();
    });
  });
}
