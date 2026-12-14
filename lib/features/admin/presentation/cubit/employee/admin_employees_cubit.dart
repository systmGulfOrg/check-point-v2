import 'package:check_point_v2/core/core.dart';

import 'package:check_point_v2/features/admin/data/models/employee/add_employee_request_body.dart';
import 'package:check_point_v2/features/admin/data/models/employee/edit_employee_request_body.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/data/repos/admin_employee_repo.dart';
import 'admin_employees_state.dart';

class AdminEmployeesCubit extends SafeCubit<AdminEmployeesState> {
  AdminEmployeesCubit({required this.employeeRepo})
    : super(const AdminEmployeesState.initial());

  final AdminEmployeeRepo employeeRepo;
  List<EmployeeModel> allEmployees = const [];
  int totalCount = 0;
  List<EmployeeModel> get employees => allEmployees;
  String? roleFilter;
  int _currentPage = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> loadEmployees({int page = 0, int pageSize = 20}) async {
    _currentPage = page;
    _hasMore = true;
    _isLoadingMore = false;
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.getEmployeesPage(
      page: page,
      pageSize: pageSize,
    );
    result.when(
      success: (data) {
        final items = data.list;
        totalCount = data.totalCount ?? items.length;
        if (items.isEmpty || items.length < pageSize) {
          _hasMore = false;
        }
        allEmployees = items;
        safeEmit(
          AdminEmployeesState.success(
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
      },
      failure: (failure) =>
          safeEmit(AdminEmployeesState.error(failure.messageKey)),
    );
  }

  Future<void> loadMoreEmployees({int pageSize = 20}) async {
    if (!_hasMore || _isLoadingMore) return;
    _isLoadingMore = true;
    final nextPage = _currentPage + 1;
    final result = await employeeRepo.getEmployeesPage(
      page: nextPage,
      pageSize: pageSize,
    );
    result.when(
      success: (data) {
        final items = data.list;
        totalCount = data.totalCount ?? totalCount;
        _isLoadingMore = false;
        if (items.isEmpty || items.length < pageSize) {
          _hasMore = false;
        }
        _currentPage = nextPage;
        allEmployees = [...allEmployees, ...items];
        safeEmit(
          AdminEmployeesState.success(
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
      },
      failure: (_) {
        _isLoadingMore = false;
      },
    );
  }

  Future<void> search(String value) async {
    final query = value.trim();
    if (query.isEmpty) {
      await loadEmployees();
      return;
    }
    _hasMore = false;
    safeEmit(const AdminEmployeesState.loading());
    final result = await employeeRepo.searchEmployees(searchKey: query);
    result.when(
      success: (data) {
        allEmployees = data;
        safeEmit(
          AdminEmployeesState.success(
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
      },
      failure: (failure) =>
          safeEmit(AdminEmployeesState.error(failure.messageKey)),
    );
  }

  void setRoleFilter(String? value) {
    roleFilter = value;
    emit(
      AdminEmployeesState.success(
        employees: _filteredEmployees,
        roleFilter: roleFilter,
      ),
    );
  }

  List<EmployeeModel> get _filteredEmployees {
    final filter = roleFilter?.toLowerCase();
    if (filter == null || filter.isEmpty) return allEmployees;
    return allEmployees
        .where(
          (employee) => employee.allRoles.any((r) => r.toLowerCase() == filter),
        )
        .toList();
  }

  Future<String?> addEmployee(AddEmployeeRequestBody body) async {
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.addEmployee(body);
    return result.when(
      success: (_) async {
        await loadEmployees();
        safeEmit(
          AdminEmployeesState.actionSuccess(
            message: 'Employee added successfully',
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
        return null;
      },
      failure: (failure) {
        safeEmit(AdminEmployeesState.error(failure.messageKey));
        return failure.messageKey;
      },
    );
  }

  Future<String?> editEmployee(String id, EditEmployeeRequestBody body) async {
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.editEmployee(id: id, body: body);
    return result.when(
      success: (_) async {
        await loadEmployees();
        safeEmit(
          AdminEmployeesState.actionSuccess(
            message: 'Employee updated successfully',
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
        return null;
      },
      failure: (failure) {
        safeEmit(AdminEmployeesState.error(failure.messageKey));
        return failure.messageKey;
      },
    );
  }

  Future<String?> deleteEmployee(String userId) async {
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.deleteEmployee(userId: userId);
    return result.when(
      success: (_) async {
        await loadEmployees();
        safeEmit(
          AdminEmployeesState.actionSuccess(
            message: 'Employee deleted successfully',
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
        return null;
      },
      failure: (failure) {
        safeEmit(AdminEmployeesState.error(failure.messageKey));
        return failure.messageKey;
      },
    );
  }

  Future<String?> setAttendancePermission(
    String supervisorId,
    bool permission,
  ) async {
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.setAttendancePermission(
      supervisorId: supervisorId,
      permission: permission,
    );
    return result.when(
      success: (_) async {
        await loadEmployees();
        safeEmit(
          AdminEmployeesState.actionSuccess(
            message: 'Permission updated successfully',
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
        return null;
      },
      failure: (failure) {
        safeEmit(AdminEmployeesState.error(failure.messageKey));
        return failure.messageKey;
      },
    );
  }

  Future<String?> setPlanPermission(
    String supervisorId,
    bool permission,
  ) async {
    emit(const AdminEmployeesState.loading());
    final result = await employeeRepo.setPlanPermission(
      supervisorId: supervisorId,
      permission: permission,
    );
    return result.when(
      success: (_) async {
        await loadEmployees();
        safeEmit(
          AdminEmployeesState.actionSuccess(
            message: 'Permission updated successfully',
            employees: _filteredEmployees,
            roleFilter: roleFilter,
          ),
        );
        return null;
      },
      failure: (failure) {
        safeEmit(AdminEmployeesState.error(failure.messageKey));
        return failure.messageKey;
      },
    );
  }
}
