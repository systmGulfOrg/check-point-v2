import '../../../../core/auth/auth_session_storage.dart';
import '../../../../core/network/api_failure_mapper.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/utils/app_date_formatter.dart';
import '../../domain/repos/leaves_repo.dart';
import '../apis/leaves_api_service.dart';
import '../models/leave_balance_model.dart';
import '../models/leave_request_body.dart';
import '../models/leave_request_model.dart';
import '../models/leave_type_model.dart';
import '../models/official_holiday_model.dart';
import '../models/short_leave_model.dart';
import '../models/short_leave_request_body.dart';

class LeavesRepoImpl implements LeavesRepo {
  LeavesRepoImpl({required this.api, required this.sessionStorage});

  final LeavesApiService api;
  final AuthSessionStorage sessionStorage;

  @override
  Future<ApiResult<List<LeaveBalanceModel>>> getLeaveBalances() async {
    try {
      final year = DateTime.now().year;
      final response = await api.getLeaveBalances(year: year);
      final rows = response.value?.balances ?? const <LeaveBalanceRowModel>[];
      return ApiResult.success([
        // Types without a yearly limit (no entitlement, nothing taken) have
        // no balance to show.
        for (final r in rows)
          if (r.entitlement != null &&
              (r.entitlement! > 0 || r.used > 0 || r.pending > 0))
            LeaveBalanceModel(
              id: r.leaveTypeId,
              leaveTypeId: r.leaveTypeId,
              leaveTypeName: r.typeName,
              year: response.value?.year ?? year,
              totalAllocated: r.entitlement!,
              usedBalance: r.used,
              remainingBalance: r.remaining ?? 0,
              carriedOver: r.carriedOver,
              pendingBalance: r.pending,
            ),
      ]);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<LeaveTypeModel>>> getLeaveTypes() async {
    try {
      final response = await api.getBackendLeaveTypes();
      final items = response.value?.list ?? [];
      if (items.isNotEmpty) {
        final models = items
            .where((t) => t.typeName != null && t.typeName!.isNotEmpty)
            .map(
              (t) => LeaveTypeModel(
                id: '${t.id ?? t.typeName}',
                typeName: t.typeName!,
                isPaid: t.isPaid ?? true,
                requiresAttachment: t.requiresAttachment ?? false,
                maxDaysPerYear: t.maxDaysPerYear ?? 21,
                isCasual: t.isCasual ?? false,
              ),
            )
            .toList();
        return ApiResult.success(models);
      }
      return const ApiResult.success(<LeaveTypeModel>[]);
    } catch (e, _) {
      return const ApiResult.success(<LeaveTypeModel>[]);
    }
  }

  @override
  Future<ApiResult<List<OfficialHolidayModel>>> getOfficialHolidays({
    int? year,
  }) async {
    try {
      final response = await api.getOfficialHolidays(year: year);
      return ApiResult.success(response.value);
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<void>> rescheduleHoliday({
    required String holidayId,
    required String holidayName,
    required DateTime newDate,
    String? note,
    bool reset = false,
    bool isCancelled = false,
    String? cancelReason,
    List<String>? excludedDepartmentIds,
    List<String>? excludedEmployeeIds,
  }) async {
    try {
      final json = {
        'holidayId': holidayId,
        'name': holidayName,
        'newDate': AppDateFormatter.formatDate(newDate),
        'note': note,
        'reset': reset,
        'isCancelled': isCancelled,
        'cancelReason': cancelReason,
        'excludedDepartmentIds': excludedDepartmentIds ?? [],
        'excludedEmployeeIds': excludedEmployeeIds ?? [],
      };
      await api.rescheduleHoliday(json);
      return const ApiResult.success(null);
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<LeaveRequestModel>> submitLeaveRequest(
    LeaveRequestBody body,
  ) async {
    try {
      final employeeId =
          await sessionStorage.readEmployeeId() ??
          await sessionStorage.readUserId() ??
          '';
      final payload = {
        'employeeId': employeeId,
        'startDate': AppDateFormatter.formatDate(body.startDate),
        'endDate': AppDateFormatter.formatDate(body.endDate),
        'reason': body.reason ?? '',
        'remark': body.reason ?? '',
        'leaveRequestType': body.leaveTypeId,
        if (body.attachmentUrl != null && body.attachmentUrl!.isNotEmpty)
          'attachmentUrl': body.attachmentUrl,
      };
      await api.submitBackendLeaveRequest(payload);
      return ApiResult.success(
        LeaveRequestModel(
          id: '0',
          leaveTypeId: body.leaveTypeId,
          employeeId: employeeId,
          startDate: body.startDate,
          endDate: body.endDate,
          totalDays: body.endDate.difference(body.startDate).inDays + 1,
          status: 'Pending',
          reason: body.reason,
          attachmentUrl: body.attachmentUrl,
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<LeaveRequestModel>>> getLeaveRequests() async {
    try {
      final response = await api.getBackendLeaveRequests();
      final currentUserId = await sessionStorage.readUserId() ?? '';
      final currentEmployeeId = await sessionStorage.readEmployeeId() ?? '';
      final token = await sessionStorage.readToken();
      final tokenPayload = token != null
          ? AuthSessionStorage.decodeJwtPayload(token)
          : null;
      final tokenEmpId =
          tokenPayload?['employeeId'] as String? ??
          tokenPayload?['EmployeeId'] as String?;
      final currentUserName = await sessionStorage.readUserName() ?? '';

      final targetIds = {
        if (currentEmployeeId.isNotEmpty) currentEmployeeId,
        if (tokenEmpId != null && tokenEmpId.isNotEmpty) tokenEmpId,
        if (currentUserId.isNotEmpty) currentUserId,
      };

      final items = response.value?.list ?? [];
      final myRequests = targetIds.isNotEmpty
          ? items.where((r) {
              if (r.employeeId != null && targetIds.contains(r.employeeId)) {
                return true;
              }
              if (currentUserName.isNotEmpty &&
                  r.employeeName?.trim().toLowerCase() ==
                      currentUserName.trim().toLowerCase()) {
                return true;
              }
              return false;
            }).toList()
          : items;

      final models = myRequests.map((r) {
        final start = r.startDate != null
            ? DateTime.tryParse(r.startDate!) ?? DateTime.now()
            : DateTime.now();
        final end = r.endDate != null
            ? DateTime.tryParse(r.endDate!) ?? DateTime.now()
            : DateTime.now();
        return LeaveRequestModel(
          id: '${r.id ?? 0}',
          leaveTypeId: r.leaveType ?? '1',
          leaveTypeName: r.leaveType,
          employeeId: r.employeeId ?? '',
          startDate: start,
          endDate: end,
          totalDays: end.difference(start).inDays + 1,
          status: r.status ?? 'Pending',
          reason: r.reason,
          attachmentUrl: r.attachmentUrl,
          directManagerId: r.directManagerId,
          directManagerName: r.directManagerName,
          hasDirectManager: r.hasDirectManager,
          rejectionReason: r.rejectionReason,
          timeline: r.timeline,
          managerName: r.managerName,
          managerActionAt: r.managerActionAt != null
              ? DateTime.tryParse(r.managerActionAt!)
              : null,
          managerRejectionReason: r.managerRejectionReason,
          hrName: r.hrName,
          hrActionAt: r.hrActionAt != null
              ? DateTime.tryParse(r.hrActionAt!)
              : null,
          hrRejectionReason: r.hrRejectionReason,
        );
      }).toList();
      return ApiResult.success(models);
    } catch (e, _) {
      return const ApiResult.success(<LeaveRequestModel>[]);
    }
  }

  @override
  Future<ApiResult<dynamic>> updateLeaveStatus(String id, String status) async {
    try {
      final model = await api.updateLeaveStatus(id, {'status': status});
      return ApiResult.success(model);
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<void>> cancelLeaveRequest(String id) async {
    try {
      await api.cancelLeaveRequest(id);
      return const ApiResult.success(null);
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<void>> deleteLeaveRequest(dynamic id) async {
    try {
      await api.deleteLeaveRequest(id);
      return const ApiResult.success(null);
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<List<ShortLeaveModel>>> getShortLeaves() async {
    try {
      final res = await api.getShortLeaves();
      List<dynamic> list = [];
      if (res is List) {
        list = res;
      } else if (res is Map<String, dynamic>) {
        if (res['value'] is List) {
          list = res['value'] as List<dynamic>;
        } else if (res['data'] is List) {
          list = res['data'] as List<dynamic>;
        }
      }
      final items = list
          .map((i) => ShortLeaveModel.fromJson(i as Map<String, dynamic>))
          .toList();
      return ApiResult.success(items);
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

  @override
  Future<ApiResult<ShortLeaveModel>> submitShortLeaveRequest(
    ShortLeaveRequestBody body,
  ) async {
    try {
      final jsonBody = <String, dynamic>{
        'date': body.date.toIso8601String(),
        'startTime': body.startTime,
        'endTime': body.endTime,
        'permitType': body.permitType,
        if (body.durationMinutes != null)
          'durationMinutes': body.durationMinutes,
        if (body.reason != null && body.reason!.isNotEmpty)
          'reason': body.reason,
      };
      final res = await api.submitShortLeaveRequest(jsonBody);
      final json = (res is Map<String, dynamic> && res['value'] is Map<String, dynamic>)
          ? res['value'] as Map<String, dynamic>
          : (res is Map<String, dynamic> ? res : <String, dynamic>{});
      return ApiResult.success(ShortLeaveModel.fromJson(json));
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }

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
    try {
      final dateStr =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final jsonBody = <String, dynamic>{
        'employeeId': employeeId,
        'date': dateStr,
        'permitType': permitType,
        'startTime': startTime,
        'endTime': endTime,
        'autoApprove': autoApprove,
        if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim(),
      };
      final res = await api.createManualPermit(jsonBody);
      final json =
          (res is Map<String, dynamic> && res['value'] is Map<String, dynamic>)
          ? res['value'] as Map<String, dynamic>
          : (res is Map<String, dynamic> ? res : <String, dynamic>{});
      return ApiResult.success(ShortLeaveModel.fromJson(json));
    } catch (e, _) {
      return ApiResult.failure(ApiFailureMapper.map(e));
    }
  }
}
