import 'package:check_point_v2/core/network/api_failure.dart';
import 'package:check_point_v2/core/network/api_result.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employees_response_model.dart';
import 'package:check_point_v2/features/admin/data/repos/admin_employee_repo.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_state.dart';
import 'package:check_point_v2/features/leaves/data/models/short_leave_model.dart';
import 'package:check_point_v2/features/leaves/domain/repos/leaves_repo.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeEmployeeRepo implements AdminEmployeeRepo {

  @override
  Future<ApiResult<EmployeesPageModel>> getEmployeesPage({
    required int page,
    required int pageSize,
  }) async => const ApiResult.success(EmployeesPageModel());
  ApiResult<List<EmployeeModel>> employeesResult = const ApiResult.success(
    <EmployeeModel>[EmployeeModel(id: 'emp-1', name: 'Ahmed Ali')],
  );

  @override
  Future<ApiResult<List<EmployeeModel>>> getEmployees({
    required int page,
    required int pageSize,
  }) async => employeesResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeLeavesRepo implements LeavesRepo {
  ApiResult<ShortLeaveModel> manualPermitResult = ApiResult.success(
    ShortLeaveModel(
      id: 'sl-1',
      employeeId: 'emp-1',
      date: DateTime(2026, 5, 10),
      startTime: '09:00',
      endTime: '11:00',
      permitType: 'LateArrival',
      totalHours: 2.0,
      status: 'Approved',
    ),
  );
  Map<String, dynamic>? lastPayload;

  @override
  Future<ApiResult<ShortLeaveModel>> createManualPermit({
    required String employeeId,
    required DateTime date,
    required String permitType,
    required String startTime,
    required String endTime,
    String? reason,
    bool autoApprove = true,
  }) async {
    lastPayload = <String, dynamic>{
      'employeeId': employeeId,
      'permitType': permitType,
      'startTime': startTime,
      'endTime': endTime,
      'autoApprove': autoApprove,
    };
    return manualPermitResult;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AdminManualPermitCubit', () {
    test('loadEmployees emits ready with loaded employees', () async {
      final empRepo = _FakeEmployeeRepo();
      final leavesRepo = _FakeLeavesRepo();
      final cubit = AdminManualPermitCubit(
        employeeRepo: empRepo,
        leavesRepo: leavesRepo,
      );

      await cubit.loadEmployees();

      expect(
        cubit.state,
        const AdminManualPermitState.ready(
          employees: [EmployeeModel(id: 'emp-1', name: 'Ahmed Ali')],
        ),
      );
      await cubit.close();
    });

    test('submitManualPermit emits submitted and forwards payload', () async {
      final empRepo = _FakeEmployeeRepo();
      final leavesRepo = _FakeLeavesRepo();
      final cubit = AdminManualPermitCubit(
        employeeRepo: empRepo,
        leavesRepo: leavesRepo,
      );

      final err = await cubit.submitManualPermit(
        employeeId: 'emp-1',
        date: DateTime(2026, 5, 10),
        permitType: 'LateArrival',
        startTime: '09:00',
        endTime: '11:00',
      );

      expect(err, isNull);
      expect(cubit.state, const AdminManualPermitState.submitted());
      expect(leavesRepo.lastPayload?['employeeId'], 'emp-1');
      expect(leavesRepo.lastPayload?['permitType'], 'LateArrival');
      await cubit.close();
    });

    test('submitManualPermit returns error key on failure', () async {
      final empRepo = _FakeEmployeeRepo();
      final leavesRepo = _FakeLeavesRepo()
        ..manualPermitResult = const ApiResult.failure(
          ApiFailure(messageKey: 'errors.server'),
        );
      final cubit = AdminManualPermitCubit(
        employeeRepo: empRepo,
        leavesRepo: leavesRepo,
      );

      final err = await cubit.submitManualPermit(
        employeeId: 'emp-1',
        date: DateTime(2026, 5, 10),
        permitType: 'LateArrival',
        startTime: '09:00',
        endTime: '11:00',
      );

      expect(err, 'errors.server');
      expect(
        cubit.state,
        const AdminManualPermitState.ready(employees: [], isSubmitting: false),
      );
      await cubit.close();
    });
  });
}
