import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/admin/data/models/leave_requests/leave_type_model.dart'
    as admin_lt;
import 'package:check_point_v2/features/employee/presentation/widgets/apply_for_leave_sheet_widget.dart';
import 'package:check_point_v2/features/employee/presentation/widgets/apply_for_permission_sheet_widget.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/attendance/employee_attendance_cubit.dart';
import '../cubit/leaves_cubit.dart';
import '../cubit/leaves_state.dart';
import '../cubit/permit_cubit.dart';
import '../../data/models/leave_request_body.dart';
import '../../data/models/leave_request_model.dart';
import '../widgets/leave_balances_list_widget.dart';
import '../widgets/leave_request_card_widget.dart';
import '../widgets/leave_request_buttons_widget.dart';
import '../widgets/leave_status_filter_widget.dart';

class LeavesDashboardScreen extends StatefulWidget {
  const LeavesDashboardScreen({super.key});

  @override
  State<LeavesDashboardScreen> createState() => _LeavesDashboardScreenState();
}

class _LeavesDashboardScreenState extends State<LeavesDashboardScreen> {
  int _selectedFilterIndex = 0;
  List<dynamic>? _cachedBalances;
  List<LeaveRequestModel>? _cachedRequests;

  @override
  void initState() {
    super.initState();
    context.read<LeavesCubit>().loadLeavesData();
  }

  Future<void> _showApplyLeaveSheet(BuildContext context) async {
    final profile = context.read<EmployeeAttendanceCubit>().employeeProfile;
    if (profile?.isTrainee == true) {
      CustomSnackBar.showError(
        context,
        message: 'leaves.traineeCannotRequest'.tr(context: context),
      );
      return;
    }
    final cubit = context.read<LeavesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => ApplyForLeaveSheetWidget(
        hireDate: profile?.hireDate,
        leaveTypes: cubit.leaveTypes
            .map(
              (t) => admin_lt.LeaveTypeModel(
                id: int.tryParse(t.id),
                typeName: t.typeName,
                isPaid: t.isPaid,
                requiresAttachment: t.requiresAttachment,
                maxDaysPerYear: t.maxDaysPerYear,
                isCasual: t.isCasual,
              ),
            )
            .toList(),
        onSubmit:
            ({
              required startDate,
              required endDate,
              required reason,
              required remark,
              required leaveRequestType,
              attachmentUrl,
            }) {
              cubit.submitLeave(
                LeaveRequestBody(
                  leaveTypeId: leaveRequestType,
                  startDate: DateTime.parse(startDate),
                  endDate: DateTime.parse(endDate),
                  reason: reason,
                  attachmentUrl: attachmentUrl,
                ),
              );
            },
      ),
    );
    if (context.mounted) {
      await context.read<LeavesCubit>().loadLeavesData();
    }
  }

  Future<void> _showApplyPermissionSheet(BuildContext context) async {
    final cubit = context.read<LeavesCubit>();
    final profile = context.read<EmployeeAttendanceCubit>().employeeProfile;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => ApplyForPermissionSheetWidget(
        shiftStart:
            profile?.todayWorkStart ?? profile?.workPolicy?.workingHoursStart,
        shiftEnd: profile?.todayWorkEnd ?? profile?.workPolicy?.workingHoursEnd,
        allowedLateMinutes:
            profile?.todayAllowedDelayTime ??
            profile?.workPolicy?.allowedDelayTime,
        onSubmit: (body) async {
          final permitCubit = sl<PermitCubit>();
          final success = await permitCubit.submit(body);
          if (success && context.mounted) {
            CustomSnackBar.showSuccess(
              context,
              message: 'permissions.request.success'.tr(),
            );
          } else if (!success && context.mounted) {
            final errorKey = permitCubit.state.maybeWhen(
              error: (msg) => msg,
              orElse: () => 'errors.unknown',
            );
            final trMsg = errorKey.tr();
            CustomSnackBar.showError(
              context,
              message: trMsg.isNotEmpty && trMsg != errorKey ? trMsg : errorKey,
            );
          }
          return success;
        },
      ),
    );
    if (context.mounted) {
      await cubit.loadLeavesData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        centerTitle: false,
        // A back arrow only when opened as its own page (e.g. from the home
        // leave card), not as the leave tab of the main screen.
        automaticallyImplyLeading:
            ModalRoute.of(context)?.settings.name == AppRoutes.leavesDashboard,
        title: Text(
          'leaves.dashboard.title'.tr(context: context),
          style: AppTextStyles.font24Bold,
        ),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.brandPrimary,
          onRefresh: context.read<LeavesCubit>().loadLeavesData,
          child: BlocConsumer<LeavesCubit, LeavesState>(
            listener: (context, state) {
              state.maybeWhen(
                submitSuccess: () {
                  CustomSnackBar.showSuccess(
                    context,
                    message: 'leaves.request.success'.tr(context: context),
                  );
                },
                actionSuccess: (message) {
                  CustomSnackBar.showSuccess(
                    context,
                    message: message.tr(context: context),
                  );
                },
                error: (message) {
                  CustomSnackBar.showError(
                    context,
                    message: message.tr(context: context),
                  );
                },
                orElse: () {},
              );
            },
            builder: (context, state) {
              state.maybeWhen(
                success: (balances, types, requests) {
                  _cachedBalances = balances;
                  _cachedRequests = requests;
                },
                orElse: () {},
              );

              if (_cachedBalances == null && _cachedRequests == null) {
                return state.maybeWhen(
                  loading: () => Skeletonizer(
                    enabled: true,
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                      itemCount: 4,
                      separatorBuilder: (_, _) => hSpace(12),
                      itemBuilder: (_, _) => Card(
                        child: ListTile(
                          title: Text(
                            'employee.leaves.leaveType'.tr(context: context),
                          ),
                          subtitle: Text(
                            'employee.leaves.count'.tr(context: context),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios),
                        ),
                      ),
                    ),
                  ),
                  error: (message) => SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(32.r),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 48.r,
                            color: AppColors.error,
                          ),
                          hSpace(12),
                          Text(
                            message.tr(context: context),
                            style: AppTextStyles.font14Regular.copyWith(
                              color: AppColors.error,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          hSpace(16),
                          OutlinedButton(
                            onPressed: () =>
                                context.read<LeavesCubit>().loadLeavesData(),
                            child: Text('common.retry'.tr(context: context)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  orElse: () => const SizedBox.shrink(),
                );
              }

              final balances = (_cachedBalances ?? []).cast<dynamic>();
              final requests = _cachedRequests ?? [];
              final profile = context.watch<EmployeeAttendanceCubit>().employeeProfile;

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (profile?.isTrainee == true) ...[
                      Container(
                        padding: EdgeInsets.all(12.r),
                        margin: EdgeInsets.only(bottom: 16.h),
                        decoration: BoxDecoration(
                          color: AppColors.softBlueBackground,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.brandPrimary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: AppColors.brandPrimary,
                              size: 20.r,
                            ),
                            wSpace(10),
                            Expanded(
                              child: Text(
                                'leaves.traineeBanner'.tr(context: context),
                                style: AppTextStyles.font12Medium.copyWith(
                                  color: AppColors.brandInk,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    LeaveRequestButtonsWidget(
                      onRequestLeave: () => _showApplyLeaveSheet(context),
                      onRequestPermit: () => _showApplyPermissionSheet(context),
                    ),
                    hSpace(20),
                    if (balances.isNotEmpty) ...[
                      Text(
                        'leaves.dashboard.balanceTitle'.tr(context: context),
                        style: AppTextStyles.font16Bold,
                      ),
                      hSpace(10),
                      Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: LeaveBalancesListWidget(
                          balances: balances.cast(),
                        ),
                      ),
                    ],
                    LeaveStatusFilterWidget(
                      selectedIndex: _selectedFilterIndex,
                      pendingCount: requests.where((r) {
                        final s = r.status.toLowerCase();
                        return s == 'pending' ||
                            s == 'pendinghr' ||
                            s == 'pendingmanager';
                      }).length,
                      onSelected: (index) =>
                          setState(() => _selectedFilterIndex = index),
                    ),
                    hSpace(16),
                    ..._buildFilteredRequests(requests),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFilteredRequests(List<LeaveRequestModel> requests) {
    final filtered = requests.where((r) {
      final s = r.status.toLowerCase();
      return switch (_selectedFilterIndex) {
        1 => s == 'pending' || s == 'pendinghr' || s == 'pendingmanager',
        2 => s == 'approved' || s == 'approvedbyhr' || s == 'approvedbymanager',
        3 => s == 'rejected' || s == 'rejectedbymanager' || s == 'rejectedbyhr',
        _ => true,
      };
    }).toList();

    if (filtered.isEmpty) {
      return [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 32.h),
          child: Center(
            child: Text(
              'employee.leaves.noLeaves'.tr(context: context),
              style: AppTextStyles.font14Regular.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ];
    }

    return filtered
        .map(
          (req) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: LeaveRequestCardWidget(
              request: req,
              onDelete: () {
                final cubit = context.read<LeavesCubit>();
                showDialog<bool>(
                  context: context,
                  builder: (dialogCtx) => AppDeleteConfirmationDialogWidget(
                    title: 'admin.leaveManagement.deleteTitle'.tr(
                      context: dialogCtx,
                    ),
                    message: 'admin.leaveManagement.deleteMessage'.tr(
                      context: dialogCtx,
                    ),
                    confirmLabel: 'admin.leaveManagement.deleteConfirm'.tr(
                      context: dialogCtx,
                    ),
                    onConfirm: () async {
                      Navigator.of(dialogCtx).pop(true);
                    },
                  ),
                ).then((confirmed) {
                  if (confirmed == true) {
                    cubit.deleteLeaveRequest(req.id);
                  }
                });
              },
            ),
          ),
        )
        .toList();
  }
}
