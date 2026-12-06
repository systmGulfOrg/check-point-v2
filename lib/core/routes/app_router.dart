import 'package:check_point_v2/features/employee_record/data/models/employee_record_args.dart';
import 'package:check_point_v2/features/employee_record/presentation/cubit/employee_record_cubit.dart';
import 'package:check_point_v2/features/employee_record/presentation/screens/employee_record_screen.dart';
import 'package:check_point_v2/features/disciplinary/presentation/cubit/disciplinary_cubit.dart';
import 'package:check_point_v2/features/disciplinary/presentation/screens/employee_deductions_screen.dart';
import 'package:check_point_v2/features/disciplinary/presentation/screens/admin_record_violation_screen.dart';
import 'package:check_point_v2/features/ai/presentation/cubit/ai_chat_cubit.dart';
import 'package:check_point_v2/features/ai/presentation/widgets/ai_chat_sheet_widget.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_employee_audit_screen.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/employee_audit/admin_employee_audit_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/pending_attendance_verification_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/verification/pending_verification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:check_point_v2/features/ai/presentation/cubit/ai_settings_cubit.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:check_point_v2/features/admin/data/models/account_requests/account_requests_response_model.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/account_requests/admin_account_requests_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/attendance/admin_attendance_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/locations/admin_branches_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/locations/admin_customers_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/locations/admin_departments_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/customer_visits/admin_customer_visits_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/employee/admin_employees_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/leave_requests/admin_leave_requests_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/plans/admin_plans_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/shifts_policies/admin_shifts_policies_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/subscription/admin_subscription_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/tasks/admin_tasks_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_attendance_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_create_employee_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_departments_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_leave_management_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_locations_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_employee_profile_screen.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/employee_profile/admin_employee_profile_cubit.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_main_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_permission_details_screen.dart';
import 'package:check_point_v2/features/admin/data/models/permissions/admin_permission_employee_model.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/permissions/admin_permissions_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_permissions_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_plans_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_request_details_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_subscription_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_shift_details_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_shifts_policies_screen.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_devices_screen.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/pending_devices/admin_pending_devices_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/widgets/admin_attendance_employee_directory_listener_widget.dart';
import 'package:check_point_v2/features/admin/presentation/widgets/admin_full_map_picker_dialog_widget.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/session/auth_session_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/profile/auth_profile_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/request_account/request_account_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/request_account_status/request_account_status_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/tenant_lookup/tenant_lookup_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/trial_signup/trial_signup_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/screens/company_code_screen.dart';
import 'package:check_point_v2/features/auth/presentation/screens/login_screen.dart';
import 'package:check_point_v2/features/auth/presentation/screens/request_access_screen.dart';
import 'package:check_point_v2/features/auth/presentation/screens/trial_signup_screen.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/attendance/employee_attendance_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/leave_requests/employee_leave_requests_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/odoo_dashboard/employee_odoo_dashboard_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/plans/employee_plans_cubit.dart';
import 'package:check_point_v2/features/leaves/presentation/cubit/leaves_cubit.dart';
import 'package:check_point_v2/features/leaves/presentation/cubit/upcoming_holiday/upcoming_holiday_cubit.dart';
import 'package:check_point_v2/features/leaves/presentation/cubit/permit_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/tasks/employee_tasks_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/screens/employee_main_screen.dart';
import 'package:check_point_v2/features/employee/presentation/screens/employee_settings_screen.dart';

import 'package:check_point_v2/features/leaves/presentation/screens/request_leave_screen.dart';
import 'package:check_point_v2/features/leaves/presentation/screens/request_permission_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/attendance/supervisor_attendance_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/leave_requests/supervisor_leave_requests_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/plans/supervisor_plans_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/tasks/supervisor_tasks_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/team/supervisor_team_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_attendance_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_leave_management_screen.dart';
import 'package:check_point_v2/features/attendance_points/data/models/points_summary_model.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/points_cubit.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/admin_points_cubit.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/admin_points_settings_cubit.dart';
import 'package:check_point_v2/features/attendance_points/presentation/cubit/exchange_cubit.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/my_points_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/point_exchange_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/points_history_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/badges_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/leaderboard_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/admin_points_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/admin_employee_points_screen.dart';
import 'package:check_point_v2/features/attendance_points/presentation/screens/admin_points_settings_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_main_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_notifications_screen.dart';
import 'package:check_point_v2/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:check_point_v2/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_plans_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_tasks_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_team_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/screens/supervisor_worker_roll_call_screen.dart';
import 'package:check_point_v2/features/supervisor/presentation/cubit/worker_roll_call/supervisor_worker_roll_call_cubit.dart';
import 'package:check_point_v2/features/remote_work/presentation/cubit/remote_work_cubit.dart';
import 'package:check_point_v2/features/remote_work/presentation/cubit/employee_work_access_cubit.dart';
import 'package:check_point_v2/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:check_point_v2/features/projects/presentation/screens/projects_screen.dart';
import 'package:check_point_v2/features/projects/presentation/screens/project_board_screen.dart';
import 'package:check_point_v2/features/leaves/presentation/screens/leaves_dashboard_screen.dart';
import 'package:check_point_v2/features/remote_work/presentation/screens/remote_work_screen.dart';
import 'package:check_point_v2/features/overtime/presentation/cubit/overtime_cubit.dart';
import 'package:check_point_v2/features/overtime/presentation/screens/overtime_screen.dart';
import 'package:check_point_v2/core/di/service_locator.dart';
import 'package:check_point_v2/core/styles/app_colors.dart';
import 'package:check_point_v2/core/styles/app_motion.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/deleted_employees/admin_deleted_employees_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_deleted_employees_screen.dart';
import 'routes.dart';

class AppRouter {
  const AppRouter._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static Route<void> _fadeRoute({
    required Widget child,
    required RouteSettings settings,
  }) => PageRouteBuilder<void>(
    settings: settings,
    transitionDuration: AppMotion.routeEnter,
    reverseTransitionDuration: AppMotion.routeExit,
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionsBuilder: (context, animation, secondaryAnimation, pageChild) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.enterCurve,
        reverseCurve: AppMotion.exitCurve,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(
            begin: AppMotion.routeScaleBegin,
            end: 1,
          ).animate(curved),
          child: pageChild,
        ),
      );
    },
  );

  static Route<T> _slideRoute<T>({
    required Widget child,
    required RouteSettings settings,
  }) => PageRouteBuilder<T>(
    settings: settings,
    transitionDuration: AppMotion.routeEnter,
    reverseTransitionDuration: AppMotion.routeExit,
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionsBuilder: (context, animation, secondaryAnimation, pageChild) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.enterCurve,
        reverseCurve: AppMotion.exitCurve,
      );
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: Offset(
              isRtl ? -AppMotion.routeSlideBegin : AppMotion.routeSlideBegin,
              0,
            ),
            end: Offset.zero,
          ).animate(curved),
          child: ScaleTransition(
            scale: Tween<double>(
              begin: AppMotion.routeScaleBegin,
              end: 1,
            ).animate(curved),
            child: pageChild,
          ),
        ),
      );
    },
  );

  static Route<void> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
      case '':
        return onGenerateRoute(
          const RouteSettings(name: AppRoutes.companyCode),
        );

      case AppRoutes.adminEmployeeAudit:
        final employeeId = settings.arguments;
        if (employeeId is! String) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid employee ID')),
            ),
          );
        }
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) =>
                sl<AdminEmployeeAuditCubit>()..loadAuditLogs(employeeId),
            child: const AdminEmployeeAuditScreen(),
          ),
        );

      case AppRoutes.adminDeletedEmployees:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider<AdminDeletedEmployeesCubit>(
            create: (_) => sl<AdminDeletedEmployeesCubit>()..load(),
            child: const AdminDeletedEmployeesScreen(),
          ),
        );

      case AppRoutes.adminEmployeeProfile:
        final employee = settings.arguments;
        if (employee is! EmployeeModel) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid employee details')),
            ),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminEmployeeProfile),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminEmployeeProfileCubit>(
                create: (_) =>
                    sl<AdminEmployeeProfileCubit>()
                      ..load(employee.id ?? '', initialEmployee: employee),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>()..loadEmployees(),
              ),
              BlocProvider<AdminDepartmentsCubit>(
                create: (_) => sl<AdminDepartmentsCubit>()..load(),
              ),
              BlocProvider<AdminBranchesCubit>(
                create: (_) => sl<AdminBranchesCubit>()..load(),
              ),
              BlocProvider<RemoteWorkCubit>(
                create: (_) => sl<RemoteWorkCubit>()..load(),
              ),
            ],
            child: AdminEmployeeProfileScreen(employee: employee),
          ),
        );
      case AppRoutes.companyCode:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.companyCode),
          child: BlocProvider<TenantLookupCubit>(
            create: (_) => sl<TenantLookupCubit>(),
            child: const CompanyCodeScreen(),
          ),
        );

      case AppRoutes.trialSignup:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.trialSignup),
          child: BlocProvider<TrialSignupCubit>(
            create: (_) => sl<TrialSignupCubit>(),
            child: const TrialSignupScreen(),
          ),
        );

      case AppRoutes.login:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.login),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<LoginCubit>(create: (_) => sl<LoginCubit>()),
              BlocProvider<RequestAccountStatusCubit>(
                create: (_) => sl<RequestAccountStatusCubit>()..load(),
              ),
            ],
            child: const LoginScreen(),
          ),
        );

      case AppRoutes.requestAccess:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.requestAccess),
          child: BlocProvider<RequestAccountCubit>(
            create: (_) => sl<RequestAccountCubit>(),
            child: const RequestAccessScreen(),
          ),
        );

      case AppRoutes.adminRequestDetails:
        final request = settings.arguments;
        if (request is! AccountRequestModel) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid request details')),
            ),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminRequestDetails),
          child: BlocProvider<AdminAccountRequestsCubit>(
            create: (_) => sl<AdminAccountRequestsCubit>(),
            child: AdminRequestDetailsScreen(request: request),
          ),
        );

      case AppRoutes.adminCreateEmployee:
        final request = settings.arguments;
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminCreateEmployee),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>(),
              ),
              BlocProvider<AdminAccountRequestsCubit>(
                create: (_) => sl<AdminAccountRequestsCubit>(),
              ),
              BlocProvider<AdminBranchesCubit>(
                create: (_) => sl<AdminBranchesCubit>()..load(),
              ),
              BlocProvider<AdminDepartmentsCubit>(
                create: (_) => sl<AdminDepartmentsCubit>()..load(),
              ),
              BlocProvider<AdminShiftsPoliciesCubit>(
                create: (_) => sl<AdminShiftsPoliciesCubit>()..load(),
              ),
              BlocProvider<RemoteWorkCubit>(
                create: (_) => sl<RemoteWorkCubit>()..load(),
              ),
            ],
            child: AdminCreateEmployeeScreen(
              accountRequest: request is AccountRequestModel ? request : null,
            ),
          ),
        );

      case AppRoutes.admin:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.admin),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AuthSessionCubit>(
                create: (_) => sl<AuthSessionCubit>(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>()..loadEmployees(),
              ),
              BlocProvider<AdminAccountRequestsCubit>(
                create: (_) => sl<AdminAccountRequestsCubit>()..loadRequests(),
              ),
              BlocProvider<AdminAttendanceCubit>(
                create: (_) => sl<AdminAttendanceCubit>()..loadAttendance(),
              ),
              BlocProvider<AdminLeaveRequestsCubit>(
                create: (_) => sl<AdminLeaveRequestsCubit>()..loadRequests(),
              ),
              BlocProvider<AdminTasksCubit>(
                create: (_) => sl<AdminTasksCubit>()..loadTasks(),
              ),
              BlocProvider<AdminPendingDevicesCubit>(
                create: (_) => sl<AdminPendingDevicesCubit>()..loadDevices(),
              ),
              BlocProvider<RemoteWorkCubit>(
                create: (_) => sl<RemoteWorkCubit>()..load(),
              ),
              BlocProvider<PendingVerificationCubit>(
                create: (_) =>
                    sl<PendingVerificationCubit>()..loadPendingVerifications(),
              ),
              BlocProvider<NotificationsCubit>(
                create: (_) => sl<NotificationsCubit>()..load(),
              ),
              // Lazy: created (and loaded) only when the AI section is shown.
              BlocProvider<AiSettingsCubit>(
                create: (_) => sl<AiSettingsCubit>(),
              ),
            ],
            child: const AdminMainScreen(),
          ),
        );

      case AppRoutes.adminPoints:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminPoints),
          child: BlocProvider<AdminPointsCubit>(
            create: (_) => sl<AdminPointsCubit>()..loadEmployees(),
            child: const AdminPointsScreen(),
          ),
        );

      case AppRoutes.adminPointsSettings:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminPointsSettings),
          child: BlocProvider<AdminPointsSettingsCubit>(
            create: (_) => sl<AdminPointsSettingsCubit>()..load(),
            child: const AdminPointsSettingsScreen(),
          ),
        );

      case AppRoutes.adminEmployeePoints:
        final employeeId = settings.arguments;
        if (employeeId is! String || employeeId.isEmpty) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid employee ID')),
            ),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminEmployeePoints),
          child: BlocProvider<PointsCubit>(
            create: (_) =>
                sl<PointsCubit>()..loadAllPointsData(employeeId: employeeId),
            child: AdminEmployeePointsScreen(employeeId: employeeId),
          ),
        );

      case AppRoutes.adminDepartments:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminDepartments),
          child: BlocProvider<AdminDepartmentsCubit>(
            create: (_) => sl<AdminDepartmentsCubit>()..load(),
            child: const AdminDepartmentsScreen(),
          ),
        );

      case AppRoutes.adminLocations:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminLocations),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminBranchesCubit>(
                create: (_) => sl<AdminBranchesCubit>()..load(),
              ),
              BlocProvider<AdminDepartmentsCubit>(
                create: (_) => sl<AdminDepartmentsCubit>()..load(),
              ),
              BlocProvider<AdminCustomersCubit>(
                create: (_) =>
                    sl<AdminCustomersCubit>()..load(type: 'Customer'),
              ),
              BlocProvider<AdminCustomerVisitsCubit>(
                create: (_) => sl<AdminCustomerVisitsCubit>()..loadAllVisits(),
              ),
            ],
            child: const AdminLocationsScreen(),
          ),
        );

      case AppRoutes.adminShiftsPolicies:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminShiftsPolicies),
          child: BlocProvider<AdminShiftsPoliciesCubit>(
            create: (_) => sl<AdminShiftsPoliciesCubit>()..load(),
            child: const AdminShiftsPoliciesScreen(),
          ),
        );

      case AppRoutes.adminPermissions:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminPermissions),
          child: BlocProvider<AdminPermissionsCubit>(
            create: (_) => sl<AdminPermissionsCubit>()..load(),
            child: const AdminPermissionsScreen(),
          ),
        );

      case AppRoutes.adminPermissionDetails:
        final supervisorKey = settings.arguments;
        if (supervisorKey is! AdminPermissionEmployeeModel) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid supervisor')),
            ),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminPermissionDetails),
          child: BlocProvider<AdminPermissionsCubit>(
            create: (_) =>
                sl<AdminPermissionsCubit>()
                  ..load(selectedUserId: supervisorKey.user.id),
            child: AdminPermissionDetailsScreen(supervisorKey: supervisorKey),
          ),
        );

      case AppRoutes.adminLeaveManagement:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminLeaveManagement),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminLeaveRequestsCubit>(
                create: (_) => sl<AdminLeaveRequestsCubit>()..loadAll(),
              ),
              BlocProvider<LeavesCubit>(create: (_) => sl<LeavesCubit>()),
              BlocProvider<AdminManualPermitCubit>(
                create: (_) => sl<AdminManualPermitCubit>(),
              ),
            ],
            child: const AdminLeaveManagementScreen(),
          ),
        );

      case AppRoutes.adminPendingDevices:
        return MaterialPageRoute(
          settings: const RouteSettings(name: AppRoutes.adminPendingDevices),
          builder: (_) => BlocProvider<AdminPendingDevicesCubit>(
            create: (_) => sl<AdminPendingDevicesCubit>(),
            child: const AdminDevicesScreen(),
          ),
        );
      case AppRoutes.adminTasks:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminTasks),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminTasksCubit>(
                create: (_) => sl<AdminTasksCubit>()..loadTasks(),
              ),
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>()..loadEmployees(),
              ),
              BlocProvider<AdminDepartmentsCubit>(
                create: (_) => sl<AdminDepartmentsCubit>()..load(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<ProjectsCubit>(create: (_) => sl<ProjectsCubit>()),
            ],
            child: const ProjectsScreen(),
          ),
        );

      case AppRoutes.adminPlans:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminPlans),
          child: BlocProvider<AdminPlansCubit>(
            create: (_) => sl<AdminPlansCubit>()..loadPlans(),
            child: const AdminPlansScreen(),
          ),
        );

      case AppRoutes.adminSubscription:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminSubscription),
          child: BlocProvider<AdminSubscriptionCubit>(
            create: (_) => sl<AdminSubscriptionCubit>()..load(),
            child: const AdminSubscriptionScreen(),
          ),
        );

      case AppRoutes.adminAttendance:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminAttendance),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>()..loadEmployees(),
              ),
              BlocProvider<AdminDepartmentsCubit>(
                create: (_) => sl<AdminDepartmentsCubit>()..load(),
              ),
              BlocProvider<AdminAttendanceCubit>(
                create: (_) => sl<AdminAttendanceCubit>()..loadAttendance(),
              ),
              BlocProvider<AdminLeaveRequestsCubit>(
                create: (_) => sl<AdminLeaveRequestsCubit>()..loadRequests(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
            ],
            child: const AdminAttendanceEmployeeDirectoryListenerWidget(
              child: AdminAttendanceScreen(),
            ),
          ),
        );

      case AppRoutes.remoteWork:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.remoteWork),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<RemoteWorkCubit>(
                create: (_) => sl<RemoteWorkCubit>()..load(),
              ),
              BlocProvider<EmployeeWorkAccessCubit>(
                create: (_) => sl<EmployeeWorkAccessCubit>()..load(),
              ),
            ],
            child: RemoteWorkScreen(sessionStorage: sl()),
          ),
        );
      case AppRoutes.overtime:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.overtime),
          child: BlocProvider<OvertimeCubit>(
            create: (_) => sl<OvertimeCubit>()..load(),
            child: const OvertimeScreen(),
          ),
        );
      case AppRoutes.disciplinaryDeductions:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.disciplinaryDeductions),
          child: BlocProvider<DisciplinaryCubit>(
            create: (_) => sl<DisciplinaryCubit>()..loadMyViolations(),
            child: const EmployeeDeductionsScreen(),
          ),
        );
      case AppRoutes.disciplinaryRecordViolation:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.disciplinaryRecordViolation),
          child: BlocProvider<DisciplinaryCubit>(
            create: (_) => sl<DisciplinaryCubit>(),
            child: const AdminRecordViolationScreen(),
          ),
        );
      case AppRoutes.projects:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.projects),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<ProjectsCubit>(create: (_) => sl<ProjectsCubit>()),
            ],
            child: const ProjectsScreen(),
          ),
        );

      case AppRoutes.adminShiftDetails:
        final shiftKey = settings.arguments;
        final shiftId = shiftKey is String ? int.tryParse(shiftKey) : null;
        if (shiftId == null) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(body: Center(child: Text('Invalid shift'))),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.adminShiftDetails),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AdminShiftsPoliciesCubit>(
                create: (_) =>
                    sl<AdminShiftsPoliciesCubit>()..load(shiftId: shiftId),
              ),
              BlocProvider<AdminEmployeesCubit>(
                create: (_) => sl<AdminEmployeesCubit>()..loadEmployees(),
              ),
            ],
            child: AdminShiftDetailsScreen(shiftKey: shiftKey as String),
          ),
        );

      case AppRoutes.supervisor:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.supervisor),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AuthSessionCubit>(
                create: (_) => sl<AuthSessionCubit>(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<SupervisorAttendanceCubit>(
                create: (_) =>
                    sl<SupervisorAttendanceCubit>()..loadAttendance(),
              ),
              BlocProvider<EmployeeAttendanceCubit>(
                create: (_) =>
                    sl<EmployeeAttendanceCubit>()..loadAttendanceHistory(),
              ),
              BlocProvider<LeavesCubit>(
                create: (_) => sl<LeavesCubit>()..loadLeavesData(),
              ),
              BlocProvider<SupervisorLeaveRequestsCubit>(
                create: (_) =>
                    sl<SupervisorLeaveRequestsCubit>()..loadLeaveRequests(),
              ),
              BlocProvider<SupervisorTasksCubit>(
                create: (_) => sl<SupervisorTasksCubit>()..loadTasks(),
              ),
              BlocProvider<ProjectsCubit>(create: (_) => sl<ProjectsCubit>()),
              BlocProvider<SupervisorPlansCubit>(
                create: (_) => sl<SupervisorPlansCubit>()..loadPlans(),
              ),
              BlocProvider<SupervisorTeamCubit>(
                create: (_) => sl<SupervisorTeamCubit>()..loadTeam(),
              ),
              BlocProvider<UpcomingHolidayCubit>(
                create: (_) =>
                    sl<UpcomingHolidayCubit>()..loadUpcomingHoliday(),
              ),
              BlocProvider<PointsCubit>(
                create: (_) => sl<PointsCubit>()..loadAllPointsData(),
              ),
              BlocProvider<NotificationsCubit>(
                create: (_) => sl<NotificationsCubit>()..load(),
              ),
              BlocProvider<RemoteWorkCubit>(
                create: (_) => sl<RemoteWorkCubit>()..load(),
              ),
              BlocProvider<PendingVerificationCubit>(
                create: (_) =>
                    sl<PendingVerificationCubit>()..loadPendingVerifications(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
            ],
            child: const SupervisorMainScreen(),
          ),
        );

      case AppRoutes.supervisorLeaveManagement:
        return _slideRoute(
          settings: const RouteSettings(
            name: AppRoutes.supervisorLeaveManagement,
          ),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupervisorLeaveRequestsCubit>(
                create: (_) =>
                    sl<SupervisorLeaveRequestsCubit>()..loadLeaveRequests(),
              ),
              BlocProvider<LeavesCubit>(create: (_) => sl<LeavesCubit>()),
            ],
            child: const SupervisorLeaveManagementScreen(),
          ),
        );

      case AppRoutes.supervisorPlans:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.supervisorPlans),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupervisorPlansCubit>(
                create: (_) => sl<SupervisorPlansCubit>()..loadPlans(),
              ),
              BlocProvider<SupervisorTeamCubit>(
                create: (_) => sl<SupervisorTeamCubit>()..loadTeam(),
              ),
            ],
            child: const SupervisorPlansScreen(),
          ),
        );

      case AppRoutes.supervisorNotifications:
        return _slideRoute(
          settings: const RouteSettings(
            name: AppRoutes.supervisorNotifications,
          ),
          child: BlocProvider<NotificationsCubit>(
            create: (_) => sl<NotificationsCubit>()..load(),
            child: const SupervisorNotificationsScreen(),
          ),
        );

      case AppRoutes.notifications:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.notifications),
          child: BlocProvider<NotificationsCubit>(
            create: (_) => sl<NotificationsCubit>()..load(),
            child: const NotificationsScreen(),
          ),
        );

      case AppRoutes.supervisorAttendance:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.supervisorAttendance),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupervisorAttendanceCubit>(
                create: (_) =>
                    sl<SupervisorAttendanceCubit>()..loadAttendance(),
              ),
              BlocProvider<SupervisorTeamCubit>(
                create: (_) => sl<SupervisorTeamCubit>()..loadTeam(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
            ],
            child: Scaffold(
              backgroundColor: AppColors.white,
              appBar: AppBar(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
              ),
              body: const SupervisorAttendanceScreen(),
            ),
          ),
        );

      case AppRoutes.supervisorWorkerRollCall:
        return _slideRoute(
          settings: const RouteSettings(
            name: AppRoutes.supervisorWorkerRollCall,
          ),
          child: BlocProvider<SupervisorWorkerRollCallCubit>(
            create: (_) => sl<SupervisorWorkerRollCallCubit>(),
            child: const SupervisorWorkerRollCallScreen(),
          ),
        );

      case AppRoutes.supervisorTasks:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.supervisorTasks),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupervisorTasksCubit>(
                create: (_) => sl<SupervisorTasksCubit>()..loadTasks(),
              ),
              BlocProvider<SupervisorTeamCubit>(
                create: (_) => sl<SupervisorTeamCubit>()..loadTeam(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
            ],
            child: Scaffold(
              backgroundColor: AppColors.white,
              appBar: AppBar(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
              ),
              body: const SupervisorTasksScreen(),
            ),
          ),
        );

      case AppRoutes.supervisorTeam:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.supervisorTeam),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupervisorTeamCubit>(
                create: (_) => sl<SupervisorTeamCubit>()..loadTeam(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
            ],
            child: Scaffold(
              backgroundColor: AppColors.white,
              appBar: AppBar(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
              ),
              body: const SupervisorTeamScreen(),
            ),
          ),
        );

      case AppRoutes.employee:
        return _fadeRoute(
          settings: const RouteSettings(name: AppRoutes.employee),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AuthSessionCubit>(
                create: (_) => sl<AuthSessionCubit>(),
              ),
              BlocProvider<AuthProfileCubit>(
                create: (_) => sl<AuthProfileCubit>()..loadProfile(),
              ),
              BlocProvider<EmployeeAttendanceCubit>(
                create: (_) =>
                    sl<EmployeeAttendanceCubit>()..loadAttendanceHistory(),
              ),
              BlocProvider<EmployeeTasksCubit>(
                create: (_) => sl<EmployeeTasksCubit>()
                  ..loadMyTasks()
                  ..loadTeamMembers(),
              ),
              BlocProvider<ProjectsCubit>(create: (_) => sl<ProjectsCubit>()),
              BlocProvider<EmployeePlansCubit>(
                create: (_) => sl<EmployeePlansCubit>()..loadMyPlans(),
              ),
              BlocProvider<LeavesCubit>(
                create: (_) => sl<LeavesCubit>()..loadLeavesData(),
              ),
              BlocProvider<EmployeeLeaveRequestsCubit>(
                create: (_) =>
                    sl<EmployeeLeaveRequestsCubit>()..loadLeaveRequests(),
              ),
              BlocProvider<EmployeeOdooDashboardCubit>(
                create: (_) =>
                    sl<EmployeeOdooDashboardCubit>()..fetchDashboardData(),
              ),
              BlocProvider<UpcomingHolidayCubit>(
                create: (_) =>
                    sl<UpcomingHolidayCubit>()..loadUpcomingHoliday(),
              ),
              BlocProvider<PointsCubit>(
                create: (_) => sl<PointsCubit>()..loadAllPointsData(),
              ),
              BlocProvider<NotificationsCubit>(
                create: (_) => sl<NotificationsCubit>()..load(),
              ),
            ],
            child: const EmployeeMainScreen(),
          ),
        );
      case AppRoutes.employeeSettings:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.employeeSettings),
          child: BlocProvider<NotificationsCubit>(
            create: (_) => sl<NotificationsCubit>()..load(),
            child: const EmployeeSettingsScreen(),
          ),
        );

      case AppRoutes.permissionsRequest:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.permissionsRequest),
          child: BlocProvider<PermitCubit>(
            create: (_) => sl<PermitCubit>(),
            child: const RequestPermissionScreen(),
          ),
        );
      case AppRoutes.leavesRequest:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.leavesRequest),
          child: BlocProvider<LeavesCubit>(
            create: (_) => sl<LeavesCubit>(),
            child: const RequestLeaveScreen(),
          ),
        );
      case AppRoutes.leavesDashboard:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.leavesDashboard),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<LeavesCubit>(
                create: (_) => sl<LeavesCubit>()..loadLeavesData(),
              ),
              BlocProvider<UpcomingHolidayCubit>(
                create: (_) =>
                    sl<UpcomingHolidayCubit>()..loadUpcomingHoliday(),
              ),
            ],
            child: const LeavesDashboardScreen(),
          ),
        );
      case AppRoutes.projectBoard:
        final args = settings.arguments;
        if (args is! ProjectBoardScreenArgs) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid project board arguments')),
            ),
          );
        }
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.projectBoard),
          child: BlocProvider<ProjectsCubit>(
            create: (_) => sl<ProjectsCubit>()..openProject(args.project),
            child: ProjectBoardScreen(
              project: args.project,
              canManage: args.canManage,
            ),
          ),
        );
      case AppRoutes.employeeRecord:
        final args = settings.arguments;
        if (args != null && args is! EmployeeRecordArgs) {
          return _fadeRoute(
            settings: settings,
            child: const Scaffold(
              body: Center(child: Text('Invalid record arguments')),
            ),
          );
        }
        final recordArgs = (args as EmployeeRecordArgs?) ?? const EmployeeRecordArgs();
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.employeeRecord),
          child: BlocProvider<EmployeeRecordCubit>(
            create: (_) => sl<EmployeeRecordCubit>()..load(forEmployee: recordArgs.employeeId),
            child: EmployeeRecordScreen(args: recordArgs),
          ),
        );
      case AppRoutes.myPoints:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.myPoints),
          child: BlocProvider<PointsCubit>(
            create: (_) => sl<PointsCubit>(),
            child: const MyPointsScreen(),
          ),
        );
      case AppRoutes.pointExchange:
        final initialSummary = settings.arguments as PointsSummaryModel?;
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.pointExchange),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<PointsCubit>(
                create: (_) => sl<PointsCubit>()..loadAllPointsData(),
              ),
              BlocProvider<ExchangeCubit>(create: (_) => sl<ExchangeCubit>()),
            ],
            child: PointExchangeScreen(initialSummary: initialSummary),
          ),
        );
      case AppRoutes.pointsHistory:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.pointsHistory),
          child: BlocProvider<PointsCubit>(
            create: (_) => sl<PointsCubit>()..loadAllPointsData(),
            child: const PointsHistoryScreen(),
          ),
        );
      case AppRoutes.pointsBadges:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.pointsBadges),
          child: BlocProvider<PointsCubit>(
            create: (_) => sl<PointsCubit>()..loadAllPointsData(),
            child: const BadgesScreen(),
          ),
        );
      case AppRoutes.pointsLeaderboard:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.pointsLeaderboard),
          child: BlocProvider<PointsCubit>(
            create: (_) => sl<PointsCubit>()..loadAllPointsData(),
            child: const LeaderboardScreen(),
          ),
        );
      case AppRoutes.pendingAttendanceVerification:
        return _slideRoute(
          settings: const RouteSettings(
            name: AppRoutes.pendingAttendanceVerification,
          ),
          child: BlocProvider<PendingVerificationCubit>(
            create: (_) => sl<PendingVerificationCubit>(),
            child: const PendingAttendanceVerificationScreen(),
          ),
        );
      case AppRoutes.aiChat:
        return _slideRoute(
          settings: const RouteSettings(name: AppRoutes.aiChat),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              bottom: false,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: BlocProvider<AiChatCubit>(
                  create: (_) => sl<AiChatCubit>(),
                  child: const AiChatSheetWidget(),
                ),
              ),
            ),
          ),
        );
      case AppRoutes.adminFullMapPicker:
        final args = settings.arguments as Map<String, dynamic>?;
        final initialPoints =
            (args?['initialPoints'] as List<LatLng>?) ?? const <LatLng>[];
        final initialAddress = (args?['initialAddress'] as String?) ?? '';
        return _slideRoute<Map<String, dynamic>>(
          settings: const RouteSettings(name: AppRoutes.adminFullMapPicker),
          child: AdminFullMapPickerDialogWidget(
            initialPoints: initialPoints,
            initialAddress: initialAddress,
          ),
        );
      default:
        debugPrint('AppRouter: Unknown route requested: "${settings.name}"');
        return _fadeRoute(
          settings: settings,
          child: const Scaffold(body: Center(child: Text('Unknown route'))),
        );
    }
  }
}
