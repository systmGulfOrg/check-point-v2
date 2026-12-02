import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:check_point_v2/features/admin/data/models/attendance/admin_attendance_model.dart';

part 'admin_attendance_state.freezed.dart';

@freezed
abstract class AdminAttendanceState with _$AdminAttendanceState {
  const factory AdminAttendanceState.initial() = _Initial;
  const factory AdminAttendanceState.loading() = _Loading;
  const factory AdminAttendanceState.success(
    List<AdminAttendanceModel> records, {
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,
  }) = _Success;
  const factory AdminAttendanceState.actionSuccess(String message) =
      _ActionSuccess;
  const factory AdminAttendanceState.error(String messageKey) = _Error;
}
