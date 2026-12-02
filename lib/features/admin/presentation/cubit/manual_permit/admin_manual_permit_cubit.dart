import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/data/repos/admin_employee_repo.dart';
import 'package:check_point_v2/features/leaves/domain/repos/leaves_repo.dart';
import 'admin_manual_permit_state.dart';

class AdminManualPermitCubit extends SafeCubit<AdminManualPermitState> {
  AdminManualPermitCubit({
    required this.employeeRepo,
    required this.leavesRepo,
  }) : super(const AdminManualPermitState.initial());

  final AdminEmployeeRepo employeeRepo;
  final LeavesRepo leavesRepo;

  List<EmployeeModel> cachedEmployees = const [];

  Future<void> loadEmployees() async {
    emit(const AdminManualPermitState.loadingEmployees());
    final result = await employeeRepo.getEmployees(page: 0, pageSize: 100);
    if (isClosed) return;
    result.when(
      success: (employees) {
        final filtered = employees
            .where((e) => e.id != null && e.id!.trim().isNotEmpty)
            .toList();
        cachedEmployees = filtered;
        safeEmit(AdminManualPermitState.ready(employees: filtered));
      },
      failure: (failure) =>
          safeEmit(AdminManualPermitState.error(failure.messageKey)),
    );
  }

  Future<String?> submitManualPermit({
    required String employeeId,
    required DateTime date,
    required String permitType,
    required String startTime,
    required String endTime,
    String? reason,
    bool autoApprove = true,
  }) async {
    emit(
      AdminManualPermitState.ready(
        employees: cachedEmployees,
        isSubmitting: true,
      ),
    );
    final result = await leavesRepo.createManualPermit(
      employeeId: employeeId,
      date: date,
      permitType: permitType,
      startTime: startTime,
      endTime: endTime,
      reason: reason,
      autoApprove: autoApprove,
    );
    if (isClosed) return null;
    return result.when(
      success: (_) {
        safeEmit(const AdminManualPermitState.submitted());
        return null;
      },
      failure: (failure) {
        safeEmit(
          AdminManualPermitState.ready(
            employees: cachedEmployees,
            isSubmitting: false,
          ),
        );
        return failure.messageKey;
      },
    );
  }
}
