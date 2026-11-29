import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../../../admin/data/models/leave_requests/admin_leave_request_model.dart';
import '../../data/models/leave_request_model.dart';
import 'leave_timeline_step_widget.dart';

class LeaveApprovalTimelineWidget extends StatelessWidget {
  const LeaveApprovalTimelineWidget({
    super.key,
    required this.status,
    this.startDate,
    this.endDate,
    this.createdAt,
    this.directManagerName,
    this.hasDirectManager,
    this.managerName,
    this.managerActionAt,
    this.managerRejectionReason,
    this.hrName,
    this.hrActionAt,
    this.hrRejectionReason,
    this.attachmentUrl,
    this.rejectionReason,
    this.isOwnRequest = false,
    this.holdingUntil,
    this.isHoldingActive = false,
    this.holdingRemainingMinutes = 0,
    this.adminObjectionNote,
    this.adminsObserverOnly = false,
    this.leaveWorkflow,
    this.secondManagerId,
    this.secondManagerName,
    this.secondManagerActionAt,
    this.awaitingSecondManager = false,
  });

  factory LeaveApprovalTimelineWidget.fromModel({
    Key? key,
    required LeaveRequestModel request,
    bool isOwnRequest = false,
  }) {
    return LeaveApprovalTimelineWidget(
      key: key,
      status: request.status,
      startDate: AppDateFormatter.formatDate(request.startDate),
      endDate: AppDateFormatter.formatDate(request.endDate),
      createdAt: request.createdAt != null
          ? AppDateFormatter.formatDate(request.createdAt!)
          : null,
      directManagerName: request.directManagerName ?? request.managerName,
      hasDirectManager: request.hasDirectManager,
      managerName: request.managerName,
      managerActionAt: request.managerActionAt != null
          ? AppDateFormatter.formatDate(request.managerActionAt!)
          : null,
      managerRejectionReason: request.managerRejectionReason,
      hrName: request.hrName,
      hrActionAt: request.hrActionAt != null
          ? AppDateFormatter.formatDate(request.hrActionAt!)
          : null,
      hrRejectionReason: request.hrRejectionReason,
      attachmentUrl: request.attachmentUrl,
      rejectionReason: request.rejectionReason,
      isOwnRequest: isOwnRequest,
      holdingUntil: request.holdingUntil,
      isHoldingActive: request.isHoldingActive ?? false,
      holdingRemainingMinutes: request.holdingRemainingMinutes ?? 0,
      adminObjectionNote: request.adminObjectionNote,
      adminsObserverOnly: request.adminsObserverOnly ?? false,
      leaveWorkflow: request.leaveWorkflow,
      secondManagerId: request.secondManagerId,
      secondManagerName: request.secondManagerName,
      secondManagerActionAt: request.secondManagerActionAt != null
          ? AppDateFormatter.formatDate(request.secondManagerActionAt!)
          : null,
      awaitingSecondManager:
          request.awaitingSecondManager ??
          (request.secondManagerId != null &&
              request.secondManagerActionAt == null &&
              request.managerActionAt != null),
    );
  }

  factory LeaveApprovalTimelineWidget.fromAdminModel({
    Key? key,
    required AdminLeaveRequestModel request,
    bool isOwnRequest = false,
  }) {
    return LeaveApprovalTimelineWidget(
      key: key,
      status: request.status ?? 'pending',
      startDate: AppDateFormatter.formatDateString(request.startDate),
      endDate: AppDateFormatter.formatDateString(request.endDate),
      createdAt: null,
      directManagerName: request.directManagerName ?? request.managerName,
      hasDirectManager: request.hasDirectManager,
      managerName: request.managerName,
      managerActionAt: AppDateFormatter.formatDateString(
        request.managerActionAt,
      ),
      managerRejectionReason: request.managerRejectionReason,
      hrName: request.hrName,
      hrActionAt: AppDateFormatter.formatDateString(request.hrActionAt),
      hrRejectionReason: request.hrRejectionReason,
      attachmentUrl: request.attachmentUrl,
      rejectionReason: request.rejectionReason,
      isOwnRequest: isOwnRequest,
      holdingUntil: request.holdingUntil,
      isHoldingActive: request.isHoldingActive ?? false,
      holdingRemainingMinutes: request.holdingRemainingMinutes ?? 0,
      adminObjectionNote: request.adminObjectionNote,
      adminsObserverOnly: request.adminsObserverOnly ?? false,
      leaveWorkflow: request.leaveWorkflow,
      secondManagerId: request.secondManagerId,
      secondManagerName: request.secondManagerName,
      secondManagerActionAt: AppDateFormatter.formatDateString(
        request.secondManagerActionAt,
      ),
      awaitingSecondManager:
          request.awaitingSecondManager ??
          (request.secondManagerId != null &&
              request.secondManagerActionAt == null &&
              request.managerActionAt != null),
    );
  }

  final String status;
  final String? startDate;
  final String? endDate;
  final String? createdAt;
  final String? directManagerName;
  final bool? hasDirectManager;
  final String? managerName;
  final String? managerActionAt;
  final String? managerRejectionReason;
  final String? hrName;
  final String? hrActionAt;
  final String? hrRejectionReason;
  final String? attachmentUrl;
  final String? rejectionReason;
  final bool isOwnRequest;
  final String? holdingUntil;
  final bool isHoldingActive;
  final int holdingRemainingMinutes;
  final String? adminObjectionNote;
  final bool adminsObserverOnly;
  final String? leaveWorkflow;
  final String? secondManagerId;
  final String? secondManagerName;
  final String? secondManagerActionAt;
  final bool awaitingSecondManager;

  void _showAttachmentDialog(BuildContext context, String url) {
    AppDocumentViewerDialogWidget.show(
      context,
      fileName: 'مستند طلب الإجازة',
      fileUrl: url,
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusLower = status.toLowerCase();
    final submittedDate = createdAt ?? startDate ?? '-';

    final noManager =
        hasDirectManager == false ||
        (directManagerName == null &&
            managerName == null &&
            hasDirectManager == null);

    final (managerStatus, managerActor) = switch (statusLower) {
      'rejectedbymanager' => (
        LeaveStepStatus.rejected,
        managerName != null
            ? '${'leaves.rejection.managerRejected'.tr(context: context)}: $managerName'
            : 'leaves.rejection.managerRejected'.tr(context: context),
      ),
      'pendinghr' || 'approved' || 'rejectedbyhr' => (
        LeaveStepStatus.completed,
        managerName != null
            ? '✓ $managerName'
            : (noManager
                  ? 'leaves.workflow.noDirectManager'.tr(context: context)
                  : 'leaves.approval.approved'.tr(context: context)),
      ),
      'pending' =>
        noManager
            ? (
                LeaveStepStatus.completed,
                'leaves.workflow.noDirectManager'.tr(context: context),
              )
            : (
                LeaveStepStatus.inProgress,
                'leaves.approval.pendingManagerReview'.tr(context: context),
              ),
      _ => (LeaveStepStatus.completed, managerName ?? directManagerName),
    };

    final (hrStatus, hrActor) = switch (statusLower) {
      'rejectedbymanager' => (
        LeaveStepStatus.waiting,
        'leaves.approval.skippedDueToManagerRejection'.tr(context: context),
      ),
      'rejectedbyhr' || 'rejected' => (
        LeaveStepStatus.rejected,
        hrName != null
            ? '${'leaves.rejection.hrRejected'.tr(context: context)}: $hrName'
            : 'leaves.rejection.hrRejected'.tr(context: context),
      ),
      'approved' => (
        LeaveStepStatus.completed,
        hrName != null
            ? '✓ $hrName'
            : 'leaves.approval.approved'.tr(context: context),
      ),
      'pendinghr' => (
        LeaveStepStatus.inProgress,
        'leaves.approval.pendingHrReview'.tr(context: context),
      ),
      'pending' =>
        noManager
            ? (
                LeaveStepStatus.inProgress,
                'leaves.approval.pendingHrReview'.tr(context: context),
              )
            : (
                LeaveStepStatus.waiting,
                'leaves.approval.waitingForManagerFirst'.tr(context: context),
              ),
      _ => (LeaveStepStatus.waiting, null),
    };

    final effectiveRejectionReason =
        rejectionReason ?? managerRejectionReason ?? hrRejectionReason;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isOwnRequest) ...[
          Container(
            padding: EdgeInsets.all(10.r),
            margin: EdgeInsets.only(bottom: 12.h),
            decoration: BoxDecoration(
              color: AppColors.softYellowBackground,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: AppColors.warningOrange.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18.r,
                  color: AppColors.warningOrange,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'leaves.workflow.selfApprovalDenied'.tr(context: context),
                    style: AppTextStyles.font12Medium.copyWith(
                      color: AppColors.brandInk,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
          margin: EdgeInsets.only(bottom: 12.h),
          decoration: BoxDecoration(
            color: AppColors.softBrandBackground,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Icon(
                Icons.supervisor_account_rounded,
                size: 16.r,
                color: AppColors.brandPrimary,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  directManagerName != null && directManagerName!.isNotEmpty
                      ? '${'leaves.workflow.directManager'.tr(context: context)}: $directManagerName'
                      : 'leaves.workflow.noDirectManager'.tr(context: context),
                  style: AppTextStyles.font12SemiBold.copyWith(
                    color: AppColors.brandPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),

        LeaveTimelineStepWidget(
          title: 'leaves.approval.stage0'.tr(context: context),
          actor: 'leaves.approval.submittedSuccessfully'.tr(context: context),
          date: submittedDate,
          status: LeaveStepStatus.completed,
          isLast: false,
        ),
        if (holdingUntil != null)
          LeaveTimelineStepWidget(
            title: 'فترة التعليق والمراجعة الإدارية',
            actor: isHoldingActive
                ? 'قيد فترة التعليق الإداري (متبقي $holdingRemainingMinutes دقيقة)'
                : 'انتهت فترة التعليق الإداري',
            date: holdingUntil != null
                ? AppDateFormatter.formatDateString(holdingUntil)
                : null,
            status: isHoldingActive
                ? LeaveStepStatus.inProgress
                : LeaveStepStatus.completed,
            isLast: false,
          ),
        LeaveTimelineStepWidget(
          title: leaveWorkflow == 'direct_manager_only'
              ? 'الاعتماد النهائي (المدير المباشر)'
              : 'leaves.approval.stage1'.tr(context: context),
          actor: isHoldingActive && statusLower == 'pending'
              ? 'في انتظار انتهاء فترة المراجعة الإدارية'
              : managerActor,
          date: managerActionAt,
          reason: managerRejectionReason,
          status: isHoldingActive && statusLower == 'pending'
              ? LeaveStepStatus.waiting
              : managerStatus,
          isLast:
              leaveWorkflow == 'direct_manager_only' && secondManagerId == null,
        ),
        if (secondManagerId != null)
          LeaveTimelineStepWidget(
            title: 'اعتماد المدير الأعلى',
            actor: secondManagerName != null
                ? (secondManagerActionAt != null
                      ? '✓ $secondManagerName'
                      : secondManagerName)
                : (secondManagerActionAt != null
                      ? 'leaves.approval.approved'.tr(context: context)
                      : (statusLower == 'pending' && managerActionAt != null
                            ? 'في انتظار اعتماد المدير الأعلى'
                            : 'leaves.approval.waitingForManagerFirst'.tr(
                                context: context,
                              ))),
            date: secondManagerActionAt,
            status: secondManagerActionAt != null
                ? (statusLower == 'rejectedbymanager' ||
                          statusLower == 'rejected'
                      ? LeaveStepStatus.rejected
                      : LeaveStepStatus.completed)
                : (statusLower == 'pending' && managerActionAt != null
                      ? LeaveStepStatus.inProgress
                      : LeaveStepStatus.waiting),
            isLast: leaveWorkflow == 'direct_manager_only',
          ),
        if (leaveWorkflow != 'direct_manager_only')
          LeaveTimelineStepWidget(
            title: 'leaves.approval.stage2'.tr(context: context),
            actor: hrActor,
            date: hrActionAt,
            reason: hrRejectionReason,
            status: secondManagerId != null && secondManagerActionAt == null
                ? LeaveStepStatus.waiting
                : hrStatus,
            isLast: true,
          ),

        if (adminObjectionNote != null && adminObjectionNote!.isNotEmpty) ...[
          SizedBox(height: 10.h),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.rate_review_outlined,
                  size: 16.r,
                  color: AppColors.warningOrange,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ملاحظة / توجيه الإدارة للمدير المباشر',
                        style: AppTextStyles.font12Bold.copyWith(
                          color: AppColors.brandInk,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        adminObjectionNote!,
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.brandInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        if (!((managerStatus == LeaveStepStatus.rejected &&
                    managerRejectionReason != null &&
                    managerRejectionReason!.isNotEmpty) ||
                (hrStatus == LeaveStepStatus.rejected &&
                    hrRejectionReason != null &&
                    hrRejectionReason!.isNotEmpty)) &&
            effectiveRejectionReason != null &&
            effectiveRejectionReason.isNotEmpty) ...[
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.softRedBackground,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.cancel_outlined, size: 16.r, color: AppColors.error),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'leaves.rejection.reason'.tr(context: context),
                        style: AppTextStyles.font12Bold.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        effectiveRejectionReason,
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.brandInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        if (attachmentUrl != null && attachmentUrl!.isNotEmpty) ...[
          SizedBox(height: 10.h),
          InkWell(
            onTap: () => _showAttachmentDialog(context, attachmentUrl!),
            borderRadius: BorderRadius.circular(8.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.attach_file_rounded,
                    size: 16.r,
                    color: AppColors.brandPrimary,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'leaves.workflow.viewAttachment'.tr(context: context),
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: AppColors.brandPrimary,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.visibility_outlined,
                    size: 16.r,
                    color: AppColors.brandPrimary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
