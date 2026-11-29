import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/admin/data/models/leave_requests/admin_leave_request_model.dart';
import 'package:check_point_v2/features/leaves/presentation/widgets/leave_approval_timeline_widget.dart';
import 'supervisor_leave_request_action_widget.dart';

class SupervisorLeaveRequestCardWidget extends StatelessWidget {
  const SupervisorLeaveRequestCardWidget({
    required this.request,
    super.key,
    this.userRole = 'Employee',
    this.isOwnRequest = false,
    this.currentUserId = '',
    this.currentEmployeeId = '',
    this.currentUserName = '',
    this.onApprove,
    this.onReject,
    this.onRevoke,
  });

  final AdminLeaveRequestModel request;
  final String userRole;
  final bool isOwnRequest;
  final String currentUserId;
  final String currentEmployeeId;
  final String currentUserName;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;

  /// Cancel an approved leave (manager / HR).
  final VoidCallback? onRevoke;

  @override
  Widget build(BuildContext context) {
    final name = request.employeeName ?? 'Employee';
    final initials = name.isNotEmpty
        ? name
              .split(' ')
              .take(2)
              .map((e) => e.isNotEmpty ? e[0].toUpperCase() : '')
              .join()
        : 'EM';
    final status = request.status?.toLowerCase() ?? 'pending';
    final isPending = status == 'pending';
    final bool isAwaitingSecondManager =
        request.awaitingSecondManager ??
        (request.secondManagerId != null &&
            request.secondManagerId!.isNotEmpty &&
            request.secondManagerActionAt == null &&
            request.managerActionAt != null);

    final (statusKey, statusColor, statusBgColor) = switch (status) {
      'pending' =>
        isAwaitingSecondManager
            ? (
                'leaves.status.pendingSecondManager',
                AppColors.warningOrange,
                AppColors.softYellowBackground,
              )
            : (
                'leaves.status.pending',
                AppColors.warningOrange,
                AppColors.softYellowBackground,
              ),
      'pendinghr' => (
        'leaves.status.pendingHR',
        AppColors.warningOrange,
        AppColors.softYellowBackground,
      ),
      'approved' => (
        'leaves.status.approved',
        AppColors.success,
        AppColors.softGreenBackground,
      ),
      'rejectedbymanager' => (
        'leaves.status.rejectedByManager',
        AppColors.error,
        AppColors.softBrandBackground,
      ),
      'rejectedbyhr' => (
        'leaves.status.rejectedByHR',
        AppColors.error,
        AppColors.softBrandBackground,
      ),
      'cancelled' => (
        'leaves.status.cancelled',
        AppColors.placeholder,
        AppColors.border,
      ),
      _ => (
        'leaves.status.rejected',
        AppColors.error,
        AppColors.softBrandBackground,
      ),
    };

    final bool isDirectManager = () {
      final directManagerId = request.directManagerId?.trim().toLowerCase();
      final directManagerName = request.directManagerName?.trim().toLowerCase();
      final currentEmp = currentEmployeeId.trim().toLowerCase();
      final currentUsr = currentUserId.trim().toLowerCase();
      final currentNm = currentUserName.trim().toLowerCase();

      if (directManagerId != null && directManagerId.isNotEmpty) {
        if (currentEmp.isNotEmpty && directManagerId == currentEmp) return true;
        if (currentUsr.isNotEmpty && directManagerId == currentUsr) return true;
        if (currentNm.isNotEmpty &&
            directManagerName != null &&
            directManagerName.isNotEmpty) {
          if (directManagerName == currentNm ||
              directManagerName.contains(currentNm) ||
              currentNm.contains(directManagerName)) {
            return true;
          }
        }
        return false;
      }

      if (directManagerName != null &&
          directManagerName.isNotEmpty &&
          directManagerName != '-') {
        if (currentNm.isNotEmpty &&
            (directManagerName == currentNm ||
                directManagerName.contains(currentNm) ||
                currentNm.contains(directManagerName))) {
          return true;
        }
        return false;
      }

      return userRole == 'Admin' || userRole == 'Supervisor';
    }();

    final bool isSecondManager = () {
      final secondId = request.secondManagerId?.trim().toLowerCase();
      final currentEmp = currentEmployeeId.trim().toLowerCase();
      final currentUsr = currentUserId.trim().toLowerCase();
      if (secondId != null && secondId.isNotEmpty) {
        if (currentEmp.isNotEmpty && secondId == currentEmp) return true;
        if (currentUsr.isNotEmpty && secondId == currentUsr) return true;
      }
      return false;
    }();

    final bool isHoldingActive = request.isHoldingActive ?? false;
    final bool isObserverOnly =
        (request.adminsObserverOnly ?? false) &&
        (userRole == 'Admin' || userRole == 'HR') &&
        !isDirectManager;

    final bool canApprove =
        !isOwnRequest &&
        isPending &&
        !isObserverOnly &&
        (isAwaitingSecondManager
            ? isSecondManager
            : (isDirectManager && !isAwaitingSecondManager));

    // The server re-checks scope, self-revoke and "already ended".
    final bool canRevoke =
        onRevoke != null &&
        !isOwnRequest &&
        status == 'approved' &&
        (isDirectManager ||
            isSecondManager ||
            userRole == 'Admin' ||
            userRole == 'HR');

    final String approveLabel = isAwaitingSecondManager
        ? 'leaves.approval.approveAsSecondManager'
        : (request.leaveWorkflow == 'direct_manager_only'
              ? 'اعتماد نهائي'
              : 'leaves.approval.approveAsManager');

    final start = AppDateFormatter.formatDateString(request.startDate);
    final end = AppDateFormatter.formatDateString(request.endDate);
    final dateRange = '$start – $end';

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 10.h),
          childrenPadding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 14.h),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppAvatarWidget(
                name: name,
                initials: initials,
                subtitle: request.leaveType,
                radius: 19.r,
                enablePreview: true,
              ),
              wSpace(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.font14SemiBold),
                    hSpace(2),
                    Text(
                      '${request.leaveType ?? 'Leave'} ($dateRange)',
                      style: AppTextStyles.font12Regular,
                    ),
                    hSpace(4),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusBgColor,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6.r,
                            height: 6.r,
                            decoration: BoxDecoration(
                              color: statusColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          wSpace(5),
                          Text(
                            statusKey.tr(context: context),
                            style: AppTextStyles.font11Medium.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isHoldingActive) ...[
                      hSpace(4),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.softYellowBackground,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(
                            color: AppColors.warningOrange.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.hourglass_top_rounded,
                              size: 13.r,
                              color: AppColors.warningOrange,
                            ),
                            wSpace(4),
                            Flexible(
                              child: Text(
                                'قيد المراجعة الإدارية (متبقي ${request.holdingRemainingMinutes ?? 0} دقيقة)',
                                style: AppTextStyles.font11Medium.copyWith(
                                  color: AppColors.brandInk,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (request.reason != null &&
                        request.reason!.isNotEmpty) ...[
                      hSpace(4),
                      Text(
                        request.reason!,
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.placeholder,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (request.attachmentUrl != null &&
                        request.attachmentUrl!.isNotEmpty) ...[
                      hSpace(4),
                      InkWell(
                        onTap: () => AppDocumentViewerDialogWidget.show(
                          context,
                          fileName:
                              'مستند طلب الإجازة - ${request.employeeName}',
                          fileUrl: request.attachmentUrl,
                        ),
                        borderRadius: BorderRadius.circular(4.r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.brandPrimary.withValues(
                              alpha: 0.08,
                            ),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.attach_file_rounded,
                                size: 12.r,
                                color: AppColors.brandPrimary,
                              ),
                              wSpace(3),
                              Text(
                                'leaves.request.hasAttachment'.tr(
                                  context: context,
                                ),
                                style: AppTextStyles.font11Regular.copyWith(
                                  color: AppColors.brandPrimary,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          children: [
            LeaveApprovalTimelineWidget.fromAdminModel(
              request: request,
              isOwnRequest: isOwnRequest,
            ),
            if (isObserverOnly) ...[
              hSpace(10),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.softBrandBackground,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.brandPrimary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.visibility_outlined,
                      size: 16.r,
                      color: AppColors.brandPrimary,
                    ),
                    wSpace(8),
                    Expanded(
                      child: Text(
                        'وضع المراقبة: اعتماد الإجازة محصور بالمدير المباشر حصراً. حساب الإدارة للمتابعة وتدوين الملاحظات.',
                        style: AppTextStyles.font11Medium.copyWith(
                          color: AppColors.brandPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (isPending &&
                !isOwnRequest &&
                isAwaitingSecondManager &&
                !isSecondManager) ...[
              hSpace(10),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.softYellowBackground,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.warningOrange.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.hourglass_top_rounded,
                      size: 16.r,
                      color: AppColors.warningOrange,
                    ),
                    wSpace(8),
                    Expanded(
                      child: Text(
                        'الطلب في انتظار اعتماد المدير الأعلى${request.secondManagerName != null ? ' (${request.secondManagerName})' : ''}',
                        style: AppTextStyles.font11Medium.copyWith(
                          color: AppColors.brandInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (canRevoke) ...[
              hSpace(12),
              SupervisorLeaveRequestActionWidget(
                labelKey: 'leaves.revoke.action',
                color: AppColors.error,
                onTap: onRevoke,
              ),
            ],
            if (canApprove) ...[
              if (isHoldingActive) ...[
                hSpace(10),
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: AppColors.softYellowBackground,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: AppColors.warningOrange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 16.r,
                        color: AppColors.warningOrange,
                      ),
                      wSpace(8),
                      Expanded(
                        child: Text(
                          'زر الاعتماد سيكون متاحاً بعد انتهاء فترة المراجعة الإدارية (متبقي ${request.holdingRemainingMinutes ?? 0} دقيقة)',
                          style: AppTextStyles.font11Medium.copyWith(
                            color: AppColors.brandInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              hSpace(12),
              Row(
                children: [
                  Expanded(
                    child: SupervisorLeaveRequestActionWidget(
                      labelKey: 'supervisor.leave.reject',
                      color: AppColors.error,
                      onTap: onReject,
                    ),
                  ),
                  Expanded(
                    child: SupervisorLeaveRequestActionWidget(
                      labelKey: approveLabel,
                      color: isHoldingActive
                          ? AppColors.placeholder
                          : AppColors.success,
                      onTap: isHoldingActive ? null : onApprove,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
