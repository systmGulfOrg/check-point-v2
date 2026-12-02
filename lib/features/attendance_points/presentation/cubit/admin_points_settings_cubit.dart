import 'package:check_point_v2/core/core.dart';

import '../../data/models/admin_points_settings_model.dart';
import '../../data/repos/attendance_points_repo.dart';
import 'admin_points_settings_state.dart';

class AdminPointsSettingsCubit extends SafeCubit<AdminPointsSettingsState> {
  AdminPointsSettingsCubit({required this.pointsRepo})
    : super(const AdminPointsSettingsState.initial());

  final AttendancePointsRepo pointsRepo;

  AdminPointsSettingsModel? currentSettings;

  Future<void> load() async {
    emit(const AdminPointsSettingsState.loading());
    final result = await pointsRepo.getAdminPointsSettings();
    if (isClosed) return;
    result.when(
      success: (settings) {
        currentSettings = settings;
        safeEmit(AdminPointsSettingsState.loaded(settings));
      },
      failure: (failure) =>
          safeEmit(AdminPointsSettingsState.error(failure.messageKey)),
    );
  }

  Future<String?> save(AdminPointsSettingsModel settings) async {
    emit(AdminPointsSettingsState.saving(settings));
    final result = await pointsRepo.updateAdminPointsSettings(settings);
    if (isClosed) return null;
    return result.when(
      success: (updated) {
        currentSettings = updated;
        safeEmit(AdminPointsSettingsState.saved(updated));
        return null;
      },
      failure: (failure) {
        safeEmit(AdminPointsSettingsState.loaded(settings));
        return failure.messageKey;
      },
    );
  }

  Future<({int? processedDays, String? errorKey})> reconcileAll() async {
    final result = await pointsRepo.recalculatePointsRange();
    if (isClosed) return (processedDays: null, errorKey: null);
    return result.when(
      success: (count) => (processedDays: count, errorKey: null),
      failure: (failure) => (processedDays: null, errorKey: failure.messageKey),
    );
  }
}
