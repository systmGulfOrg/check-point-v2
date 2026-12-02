import 'dart:async';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/employee/domain/use_cases/resolve_today_attendance.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:check_point_v2/features/admin/data/models/attendance/admin_attendance_model.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/data/models/locations/customer_response_model.dart';
import 'package:check_point_v2/features/admin/data/models/locations/customer_visit_model.dart';
import 'package:check_point_v2/features/admin/data/models/locations/branch_response_model.dart';
import 'package:check_point_v2/features/admin/data/repos/admin_customer_visits_repo.dart';
import 'package:check_point_v2/features/employee/data/repos/employee_attendance_repo.dart';
import 'package:check_point_v2/features/employee/domain/use_cases/employee_check_in_use_case.dart';
import 'package:check_point_v2/features/employee/domain/use_cases/employee_check_out_use_case.dart';
import 'package:check_point_v2/features/overtime/data/models/overtime_request_model.dart';
import 'package:check_point_v2/features/overtime/data/repos/overtime_repo.dart';
import 'employee_attendance_state.dart';

class EmployeeAttendanceCubit extends SafeCubit<EmployeeAttendanceState> {
  EmployeeAttendanceCubit({
    required this.attendanceRepo,
    required this.sessionStorage,
    required this.checkInUseCase,
    required this.checkOutUseCase,
    required this.attendanceVerificationService,
    required this.overtimeRepo,
    this.visitsRepo,
  }) : super(const EmployeeAttendanceState.initial()) {
    // Once queued punches reach the server, show the server's record instead.
    if (sl.isRegistered<AttendanceSyncService>()) {
      _syncSubscription = sl<AttendanceSyncService>().syncCompleted.listen(
        (_) => unawaited(loadAttendanceHistory()),
      );
    }
  }

  StreamSubscription<void>? _syncSubscription;

  final EmployeeAttendanceRepo attendanceRepo;
  final AuthSessionStorage sessionStorage;
  final EmployeeCheckInUseCase checkInUseCase;
  final EmployeeCheckOutUseCase checkOutUseCase;
  final AttendanceVerificationService attendanceVerificationService;
  final OvertimeRepo overtimeRepo;
  final AdminCustomerVisitsRepo? visitsRepo;

  AdminAttendanceModel? todayAttendance;
  EmployeeModel? employeeProfile;
  List<OvertimeRequestModel> todayOvertimeRequests = [];
  List<CustomerVisitModel> todayCustomerVisits = const [];

  bool get hasTodayCustomerVisits => todayCustomerVisits.isNotEmpty;

  static List<CustomerVisitModel> filterTodayVisitsForEmployee(
    List<CustomerVisitModel> visits,
    EmployeeModel? profile, {
    DateTime? now,
  }) {
    final todayStr = AppDateFormatter.formatYearMonthDay(now ?? DateTime.now());
    final currentEmpId = profile?.id;
    final currentEmpName = profile?.name?.trim().toLowerCase();

    return visits.where((v) {
      if (v.status == 'cancelled') return false;
      final isToday =
          v.visitDate == todayStr || v.visitDate?.startsWith(todayStr) == true;
      if (!isToday) return false;

      final isAttendeeId =
          currentEmpId != null && v.attendees.contains(currentEmpId);
      final isAttendeeName =
          currentEmpName != null &&
          v.attendees.any((a) => a.toLowerCase().contains(currentEmpName));
      final isCreator = currentEmpId != null && v.createdBy == currentEmpId;
      return isAttendeeId || isAttendeeName || isCreator;
    }).toList();
  }

  Future<EmployeeModel?> loadEmployeeProfile() async {
    final employeeId = await sessionStorage.readUserId();
    if (employeeId == null || employeeId.isEmpty) return null;
    final result = await attendanceRepo.getEmployeeById(employeeId);
    return result.when(
      success: (data) {
        employeeProfile = data;
        if (data.branchId != null) {
          sessionStorage.saveBranchId(data.branchId!);
        }
        return data;
      },
      failure: (_) => null,
    );
  }

  bool hasClockIn(AdminAttendanceModel? attendance) =>
      _hasAttendanceTime(attendance?.clockInTime);

  bool hasClockOut(AdminAttendanceModel? attendance) =>
      _hasAttendanceTime(attendance?.clockOutTime);

  bool _hasAttendanceTime(String? rawTime) =>
      AppDateFormatter.formatTimeString(rawTime) != '--:--';

  String? selectedImageBase64;
  CustomerModel? selectedTarget;
  BranchModel? selectedBranch;
  LatLng? currentLocation;

  Future<void> loadBranches() async {
    emit(const EmployeeAttendanceState.loading());
    final employeeId = await sessionStorage.readUserId();
    int? branchId = await sessionStorage.readBranchId();
    if (branchId == null && employeeProfile?.branchId != null) {
      branchId = employeeProfile!.branchId;
    }
    if (branchId == null && employeeId != null && employeeId.isNotEmpty) {
      final employeeResult = await attendanceRepo.getEmployeeById(employeeId);
      final id = employeeResult.when(
        success: (data) => data.branchId,
        failure: (_) => null,
      );
      if (id != null) {
        branchId = id;
        await sessionStorage.saveBranchId(id);
      }
    }
    final ApiResult<List<BranchModel>> result;
    if (branchId != null) {
      final branchResult = await attendanceRepo.getBranchById(branchId);
      result = await branchResult.when(
        success: (data) async => ApiResult.success([data]),
        failure: (_) => attendanceRepo.getBranches(),
      );
    } else {
      result = await attendanceRepo.getBranches();
    }
    result.when(
      success: (data) => safeEmit(EmployeeAttendanceState.branchesLoaded(data)),
      failure: (failure) {
        // Offline resilience: if branch cache is missing, construct fallback from profile
        final fallbackName = employeeProfile?.branchName ?? 'Office';
        final fallbackBranch = BranchModel(
          id: branchId ?? employeeProfile?.branchId,
          name: fallbackName,
          location: fallbackName,
          coordinates: const [],
        );
        safeEmit(EmployeeAttendanceState.branchesLoaded([fallbackBranch]));
      },
    );
  }

  Future<void> checkIn({
    required String area,
    String? customerId,
    String? locationLabel,
    LatLng? targetCenter,
    List<LatLng> targetPolygon = const [],
  }) async {
    emit(const EmployeeAttendanceState.loading());
    final connectivityCubit = sl.isRegistered<ConnectivityCubit>()
        ? sl<ConnectivityCubit>()
        : null;
    final hasInterface = connectivityCubit?.hasNetworkInterface ?? true;
    final isOnline = connectivityCubit?.state.isOnline ?? true;

    final verification = await attendanceVerificationService.verify(
      biometricReason: 'Verify your identity to check in',
      center: targetCenter,
      polygon: targetPolygon,
      requireLocation: area != 'Remote',
      requirePlayIntegrity: isOnline && hasInterface,
    );
    if (!verification.isAllowed) {
      safeEmit(EmployeeAttendanceState.error(verification.messageKey!));
      return;
    }
    currentLocation = verification.location;

    // If device has absolutely no network interface (e.g. Airplane mode), enqueue offline directly
    if (!hasInterface) {
      await _enqueueOfflineCheckIn(
        area: area,
        customerId: customerId,
        verification: verification,
      );
      return;
    }

    // Attempt live online check-in first whenever network interface is present
    final result = await checkInUseCase(
      area: area,
      customerId: customerId ?? selectedTarget?.id?.toString(),
      locationLabel: locationLabel,
      currentLocation: currentLocation,
      sample: verification.sample,
      selectedImageBase64: selectedImageBase64,
    );

    await result.when(
      success: (data) async {
        todayAttendance = data;
        connectivityCubit?.markOnline();
        safeEmit(EmployeeAttendanceState.checkInSuccess(data));
      },
      failure: (failure) async {
        // Fall back to offline enqueue only on genuine network failure
        if (failure.messageKey == 'errors.network') {
          connectivityCubit?.markOffline();
          await _enqueueOfflineCheckIn(
            area: area,
            customerId: customerId,
            verification: verification,
          );
        } else {
          safeEmit(EmployeeAttendanceState.error(failure.messageKey));
        }
      },
    );
  }

  Future<void> _enqueueOfflineCheckIn({
    required String area,
    String? customerId,
    required AttendanceVerificationResult verification,
  }) async {
    final clockSnapshot = await sl<DeviceClockService>().getClockSnapshot();
    final db = sl<AppDatabase>();
    final latestAnchor =
        await (db.select(db.timeAnchors)
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.id)])
              ..limit(1))
            .getSingleOrNull();

    await sl<AttendanceSyncService>().enqueue(
      type: 'in',
      wallClock: clockSnapshot.wallClock,
      monotonicMs: clockSnapshot.monotonicMs,
      bootId: clockSnapshot.bootId,
      anchorServerTime: latestAnchor?.serverTime,
      anchorMonotonicMs: latestAnchor?.monotonicMs.toInt(),
      anchorBootId: latestAnchor?.bootId,
      latitude: currentLocation?.latitude,
      longitude: currentLocation?.longitude,
      accuracyM: verification.sample?.accuracy,
      mockLocationDetected: verification.sample?.isMockFromNative ?? false,
      area: area,
      customerId: customerId ?? selectedTarget?.id?.toString(),
    );

    final now = clockSnapshot.wallClock.toLocal();
    final localDateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final localTimeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

    final optimisticModel = AdminAttendanceModel(
      clockInTime: localTimeStr,
      attendanceDate: localDateStr,
      area: area,
      customerId: customerId ?? selectedTarget?.id?.toString(),
      status: 'Present',
    );
    todayAttendance = optimisticModel;
    safeEmit(EmployeeAttendanceState.checkInSuccess(optimisticModel));
  }

  Future<LatLng?> refreshCurrentLocation() async {
    currentLocation = await attendanceVerificationService.locationService
        .getCurrentPosition();
    return currentLocation;
  }

  bool isWithinAttendanceArea({
    required LatLng point,
    LatLng? center,
    List<LatLng> polygon = const [],
  }) => attendanceVerificationService.isWithinArea(
    point: point,
    center: center,
    polygon: polygon,
  );

  Future<void> checkOut({
    LatLng? targetCenter,
    List<LatLng> targetPolygon = const [],
  }) async {
    emit(const EmployeeAttendanceState.loading());
    final connectivityCubit = sl.isRegistered<ConnectivityCubit>()
        ? sl<ConnectivityCubit>()
        : null;
    final hasInterface = connectivityCubit?.hasNetworkInterface ?? true;
    final isOnline = connectivityCubit?.state.isOnline ?? true;

    final verification = await attendanceVerificationService.verify(
      biometricReason: 'Verify your identity to check out',
      center: targetCenter,
      polygon: targetPolygon,
      requireLocation:
          todayAttendance?.area != 'Remote' &&
          employeeProfile?.todayWorkMode != 'remote',
      requirePlayIntegrity: isOnline && hasInterface,
    );
    if (!verification.isAllowed) {
      safeEmit(EmployeeAttendanceState.error(verification.messageKey!));
      return;
    }
    currentLocation = verification.location;

    // If device has absolutely no network interface (e.g. Airplane mode), enqueue offline directly
    if (!hasInterface) {
      await _enqueueOfflineCheckOut(verification: verification);
      return;
    }

    // Attempt live online check-out first whenever network interface is present
    final result = await checkOutUseCase(
      selectedImageBase64: selectedImageBase64,
      currentLocation: currentLocation,
      sample: verification.sample,
    );

    await result.when(
      success: (data) async {
        todayAttendance = data;
        connectivityCubit?.markOnline();
        safeEmit(EmployeeAttendanceState.checkOutSuccess(data));
      },
      failure: (failure) async {
        // Fall back to offline enqueue only on genuine network failure
        if (failure.messageKey == 'errors.network') {
          connectivityCubit?.markOffline();
          await _enqueueOfflineCheckOut(verification: verification);
        } else {
          safeEmit(EmployeeAttendanceState.error(failure.messageKey));
        }
      },
    );
  }

  Future<void> _enqueueOfflineCheckOut({
    required AttendanceVerificationResult verification,
  }) async {
    final clockSnapshot = await sl<DeviceClockService>().getClockSnapshot();
    final db = sl<AppDatabase>();
    final latestAnchor =
        await (db.select(db.timeAnchors)
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.id)])
              ..limit(1))
            .getSingleOrNull();

    await sl<AttendanceSyncService>().enqueue(
      type: 'out',
      wallClock: clockSnapshot.wallClock,
      monotonicMs: clockSnapshot.monotonicMs,
      bootId: clockSnapshot.bootId,
      anchorServerTime: latestAnchor?.serverTime,
      anchorMonotonicMs: latestAnchor?.monotonicMs.toInt(),
      anchorBootId: latestAnchor?.bootId,
      latitude: currentLocation?.latitude,
      longitude: currentLocation?.longitude,
      accuracyM: verification.sample?.accuracy,
      mockLocationDetected: verification.sample?.isMockFromNative ?? false,
    );

    final now = clockSnapshot.wallClock.toLocal();
    final localDateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final localTimeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

    final optimisticModel = AdminAttendanceModel(
      id: todayAttendance?.id,
      employeeId: todayAttendance?.employeeId,
      employeeName: todayAttendance?.employeeName,
      clockInTime: todayAttendance?.clockInTime,
      clockOutTime: localTimeStr,
      attendanceDate: todayAttendance?.attendanceDate ?? localDateStr,
      area: todayAttendance?.area,
      status: 'Present',
    );
    todayAttendance = optimisticModel;
    safeEmit(EmployeeAttendanceState.checkOutSuccess(optimisticModel));
  }

  List<AdminAttendanceModel> _allHistoryRecords = [];
  Set<String> selectedStatusFilters = {};
  String selectedDaysFilter = 'all';

  Future<void> loadCustomersByType(String type) async {
    emit(const EmployeeAttendanceState.loading());
    final result = await attendanceRepo.getCustomersByType(type);
    result.when(
      success: (data) {
        if (data.isNotEmpty) {
          selectedTarget = data.first;
        }
        safeEmit(EmployeeAttendanceState.targetsLoaded(data));
      },
      failure: (failure) =>
          safeEmit(EmployeeAttendanceState.error(failure.messageKey)),
    );
  }

  Future<void> loadAttendanceHistory() async {
    emit(const EmployeeAttendanceState.loading());
    final employeeId = await sessionStorage.readUserId() ?? '';
    final isOnline = sl.isRegistered<ConnectivityCubit>()
        ? sl<ConnectivityCubit>().state.isOnline
        : true;

    // If online, flush any pending offline attendance first so server creates the records
    if (isOnline) {
      try {
        await sl<AttendanceSyncService>().syncPending();
      } catch (_) {}
    }

    if (employeeId.isNotEmpty) {
      final profileResult = await attendanceRepo.getEmployeeById(employeeId);
      profileResult.when(
        success: (data) => employeeProfile = data,
        failure: (_) {},
      );
    }
    final result = await attendanceRepo.getAttendanceHistory(
      employeeId: employeeId,
    );
    final overtimeResult = await overtimeRepo.getRequests();
    overtimeResult.when(
      success: (requests) => todayOvertimeRequests = requests,
      failure: (_) => todayOvertimeRequests = [],
    );
    // Online this is the server's list; offline the repo returns its cached
    // copy. Either way it is the server's view of today.
    AdminAttendanceModel? serverToday;
    result.when(
      success: (data) {
        _allHistoryRecords = data;
        serverToday = _findTodayRecord(data);
      },
      failure: (_) {},
    );

    final now = DateTime.now();
    var queuedToday = const <PendingAttendanceTableData>[];
    try {
      queuedToday = await sl<AttendanceSyncService>().queuedForDay(now);
    } catch (_) {}

    todayAttendance = resolveTodayAttendance(
      serverToday: serverToday,
      queuedToday: queuedToday,
      today: now,
    );

    if (sessionStorage.isFeatureEnabled('customer_visits')) {
      final resolvedVisitsRepo =
          visitsRepo ??
          (sl.isRegistered<AdminCustomerVisitsRepo>()
              ? sl<AdminCustomerVisitsRepo>()
              : null);
      if (resolvedVisitsRepo != null) {
        try {
          final visitsResult = await resolvedVisitsRepo.getAllVisits();
          visitsResult.when(
            success: (visits) => todayCustomerVisits =
                filterTodayVisitsForEmployee(visits, employeeProfile, now: now),
            failure: (_) => todayCustomerVisits = const [],
          );
        } catch (_) {
          todayCustomerVisits = const [];
        }
      }
    } else {
      todayCustomerVisits = const [];
    }

    _applyFilters();
  }

  int get todayOvertimeMinutes {
    final now = DateTime.now();
    final todayStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    return todayOvertimeRequests
        .where(
          (r) =>
              r.requestDate.startsWith(todayStr) &&
              r.status.toLowerCase() != 'rejected',
        )
        .fold(0, (sum, r) => sum + r.durationMinutes);
  }

  String? get todayWorkedHoursWithOvertime {
    final raw = todayAttendance?.dayHours;
    var baseMinutes = 0;
    if (raw != null && raw.trim().isNotEmpty && raw != 'null') {
      if (raw.contains(':')) {
        final parts = raw.split(':');
        final hours = int.tryParse(parts[0]) ?? 0;
        final mins = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
        baseMinutes = hours * 60 + mins;
      } else {
        final numValue = double.tryParse(raw);
        if (numValue != null) {
          baseMinutes = (numValue * 60).round();
        }
      }
    } else if (todayAttendance?.clockInTime != null) {
      final inTime = _parseDate(todayAttendance!.clockInTime);
      if (inTime != null) {
        final outTime =
            _parseDate(todayAttendance!.clockOutTime) ?? DateTime.now();
        final diff = outTime.difference(inTime).inMinutes;
        if (diff > 0) baseMinutes = diff;
      }
    }

    final overtime = todayOvertimeMinutes;
    final totalMinutes = baseMinutes + overtime;
    if (totalMinutes <= 0) {
      return raw;
    }

    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    if (hours > 0 && mins > 0) {
      return '${hours}h ${mins}m';
    } else if (hours > 0) {
      return '${hours}h';
    } else {
      return '${mins}m';
    }
  }

  AdminAttendanceModel? _findTodayRecord(List<AdminAttendanceModel> records) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final matches = records.where((record) {
      final date = _parseDate(record.attendanceDate);
      return date != null && DateTime(date.year, date.month, date.day) == today;
    }).toList();
    if (matches.isEmpty) return null;
    matches.sort((a, b) {
      final aTime = _parseDate(a.clockInTime) ?? DateTime(1900);
      final bTime = _parseDate(b.clockInTime) ?? DateTime(1900);
      return bTime.compareTo(aTime);
    });
    return matches.first;
  }

  void toggleStatusFilter(String status) {
    if (selectedStatusFilters.contains(status)) {
      selectedStatusFilters.remove(status);
    } else {
      selectedStatusFilters.add(status);
    }
    _applyFilters();
  }

  void setDaysFilter(String daysFilter) {
    selectedDaysFilter = daysFilter;
    _applyFilters();
  }

  void resetFilters() {
    selectedStatusFilters.clear();
    selectedDaysFilter = 'all';
    _applyFilters();
  }

  void _applyFilters() {
    if (isClosed) return;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final filtered = _allHistoryRecords.where((record) {
      final recordDate = _parseDate(record.attendanceDate);
      if (recordDate != null) {
        final recordDay = DateTime(
          recordDate.year,
          recordDate.month,
          recordDate.day,
        );
        switch (selectedDaysFilter) {
          case 'today':
            if (!recordDay.isAtSameMomentAs(today)) return false;
          case 'last7':
            final start = today.subtract(const Duration(days: 7));
            if (recordDay.isBefore(start) || recordDay.isAfter(today)) {
              return false;
            }
          case 'last30':
            final start = today.subtract(const Duration(days: 30));
            if (recordDay.isBefore(start) || recordDay.isAfter(today)) {
              return false;
            }
          case 'all':
          default:
            break;
        }
      }

      if (selectedStatusFilters.isEmpty) return true;

      final isLate = record.isLate == true;
      final isEarly = record.isEarly == true;
      final isAttended = !isLate && !isEarly;

      bool matches = false;
      if (selectedStatusFilters.contains('attended') && isAttended) {
        matches = true;
      }
      if (selectedStatusFilters.contains('early_check_in') && !isLate) {
        matches = true;
      }
      if (selectedStatusFilters.contains('late') && isLate) matches = true;
      if (selectedStatusFilters.contains('early') && isEarly) matches = true;

      return matches;
    }).toList();

    emit(EmployeeAttendanceState.historyLoaded(filtered));
  }

  DateTime? _parseDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      return DateTime.parse(raw);
    } catch (_) {
      try {
        final parts = raw.split('-');
        if (parts.length >= 3) {
          final year = int.parse(parts[0]);
          final month = int.parse(parts[1]);
          final dayStr = parts[2].split('T').first.split(' ').first;
          final day = int.parse(dayStr);
          return DateTime(year, month, day);
        }
      } catch (_) {}
      return null;
    }
  }

  void validateCircleLocation(LatLng targetCenter, double radiusMeters) {
    if (currentLocation == null) {
      emit(
        const EmployeeAttendanceState.areaValidationError(
          'errors.locationUnavailable',
        ),
      );
      return;
    }
    final distance = attendanceRepo.checkAccessibleAreaForCircle(
      targetCenter,
      currentLocation!,
    );
    if (distance <= radiusMeters) {
      emit(const EmployeeAttendanceState.areaValidationSuccess());
    } else {
      emit(
        const EmployeeAttendanceState.areaValidationError(
          'errors.outsideAttendanceArea',
        ),
      );
    }
  }

  void validatePolygonLocation(List<LatLng> polygon) {
    if (currentLocation == null) {
      emit(
        const EmployeeAttendanceState.areaValidationError(
          'errors.locationUnavailable',
        ),
      );
      return;
    }
    final isInPolygon = attendanceRepo.checkAccessibleAreaForPolygon(
      currentLocation!,
      polygon,
    );
    if (isInPolygon) {
      emit(const EmployeeAttendanceState.areaValidationSuccess());
    } else {
      emit(
        const EmployeeAttendanceState.areaValidationError(
          'errors.outsideAttendanceArea',
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _syncSubscription?.cancel();
    return super.close();
  }
}
