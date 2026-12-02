import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';

part 'admin_manual_permit_state.freezed.dart';

@freezed
class AdminManualPermitState with _$AdminManualPermitState {
  const factory AdminManualPermitState.initial() = AdminManualPermitInitial;
  const factory AdminManualPermitState.loadingEmployees() =
      AdminManualPermitLoadingEmployees;
  const factory AdminManualPermitState.ready({
    required List<EmployeeModel> employees,
    @Default(false) bool isSubmitting,
  }) = AdminManualPermitReady;
  const factory AdminManualPermitState.submitted() = AdminManualPermitSubmitted;
  const factory AdminManualPermitState.error(String messageKey) =
      AdminManualPermitError;
}
