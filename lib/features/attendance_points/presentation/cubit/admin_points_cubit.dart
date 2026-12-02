import 'package:check_point_v2/core/core.dart';

import '../../data/repos/attendance_points_repo.dart';
import 'admin_points_state.dart';

class AdminPointsCubit extends SafeCubit<AdminPointsState> {
  AdminPointsCubit({required this.pointsRepo})
    : super(const AdminPointsState.initial());

  final AttendancePointsRepo pointsRepo;

  Future<void> loadEmployees({String? search}) async {
    emit(const AdminPointsState.loading());
    final result = await pointsRepo.getAdminPointsEmployees(search: search);
    if (isClosed) return;
    result.when(
      success: (page) => safeEmit(AdminPointsState.loaded(page)),
      failure: (failure) =>
          safeEmit(AdminPointsState.error(failure.messageKey)),
    );
  }

  Future<({int? processedDays, String? errorKey})> reconcileAll() async {
    final result = await pointsRepo.recalculatePointsRange();
    if (isClosed) return (processedDays: null, errorKey: null);
    return result.when(
      success: (count) async {
        await loadEmployees();
        return (processedDays: count, errorKey: null);
      },
      failure: (failure) =>
          (processedDays: null, errorKey: failure.messageKey),
    );
  }
}
