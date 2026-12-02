import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../../data/models/points_history_model.dart';
import 'points_history_reason_widget.dart';

class PointsHistoryItemCardWidget extends StatelessWidget {
  const PointsHistoryItemCardWidget({
    required this.item,
    this.onCancelTap,
    super.key,
  });

  final PointsHistoryItemModel item;
  final VoidCallback? onCancelTap;

  @override
  Widget build(BuildContext context) {
    final isGreen = item.pointType.toUpperCase() == 'GREEN';
    final isRed = item.pointType.toUpperCase() == 'RED';
    final isCancelled = item.status.toUpperCase() == 'CANCELLED';
    final isPending = item.status.toUpperCase() == 'PENDING';

    final Color badgeColor = isCancelled
        ? AppColors.textSecondary
        : isGreen
        ? AppColors.success
        : isRed
        ? AppColors.error
        : AppColors.textPrimary;

    final String sign = isGreen ? '+' : '-';
    final parsedDate = DateTime.tryParse(item.attendanceDate);
    final formattedDate = parsedDate == null
        ? item.attendanceDate.split('T').first
        : DateFormat.yMd(context.locale.toString()).format(parsedDate);

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isCancelled
              ? AppColors.border
              : badgeColor.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  '$sign${item.points}',
                  textDirection: ui.TextDirection.ltr,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: badgeColor,
                    decoration: isCancelled ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              wSpace(10),
              Expanded(
                child: PointsHistoryReasonWidget(
                  item: item,
                  style: AppTextStyles.font14Bold.copyWith(
                    decoration: isCancelled ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              wSpace(8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: isPending
                      ? AppColors.warningOrange.withValues(alpha: 0.1)
                      : isCancelled
                      ? AppColors.error.withValues(alpha: 0.1)
                      : AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  switch (item.status.toUpperCase()) {
                    'PENDING' => 'points.status.pending'.tr(),
                    'CONFIRMED' || 'APPROVED' => 'points.status.confirmed'.tr(),
                    'CANCELLED' => 'points.status.cancelled'.tr(),
                    'AVAILABLE' => 'points.status.available'.tr(),
                    _ => item.status,
                  },
                  style: AppTextStyles.font10Medium.copyWith(
                    color: isPending
                        ? AppColors.warningOrange
                        : isCancelled
                        ? AppColors.error
                        : AppColors.success,
                  ),
                ),
              ),
            ],
          ),
          if (isCancelled && item.cancelReasonKey != null) ...[
            hSpace(6),
            Text(
              item.cancelReasonKey!.tr(context: context),
              style: AppTextStyles.font12Medium.copyWith(color: AppColors.success),
            ),
          ],
          hSpace(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formattedDate,
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              if (item.cancelReason != null)
                Flexible(
                  child: Text(
                    item.cancelReason!,
                    style: AppTextStyles.font12Regular.copyWith(
                      color: AppColors.error,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (!isCancelled && onCancelTap != null)
                TextButton.icon(
                  onPressed: onCancelTap,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.error,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(Icons.cancel_outlined, size: 15.r),
                  label: Text(
                    'points.admin.cancelPoint'.tr(context: context),
                    style: AppTextStyles.font11Bold.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
