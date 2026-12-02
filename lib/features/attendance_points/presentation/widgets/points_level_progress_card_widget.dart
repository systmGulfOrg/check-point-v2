import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../../data/models/points_summary_model.dart';

class PointsLevelProgressCardWidget extends StatelessWidget {
  const PointsLevelProgressCardWidget({required this.summary, super.key});

  final PointsSummaryModel summary;

  @override
  Widget build(BuildContext context) {
    final level = summary.level;
    final streak = summary.streak;
    final tierUpper = level.tier.toUpperCase();
    final isMaxTier =
        tierUpper == 'DIAMOND' ||
        level.nextLevelPoints == null ||
        level.nextLevelPoints! <= level.currentPoints;
    final effectiveProgress = isMaxTier ? 1.0 : level.progress.clamp(0.0, 1.0);

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: AppColors.softBrandBackground,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Icon(
                      Icons.stars_rounded,
                      color: AppColors.brandPrimary,
                      size: 26.r,
                    ),
                  ),
                  wSpace(14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'points.tier.$tierUpper'.tr(context: context),
                        style: AppTextStyles.font18Bold,
                      ),
                      hSpace(2),
                      Text(
                        '${level.currentPoints} pts',
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (streak.currentStreak > 0)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warningOrange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: AppColors.warningOrange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        size: 18.r,
                        color: AppColors.warningOrange,
                      ),
                      wSpace(4),
                      Text(
                        'points.streakDays'.tr(
                          context: context,
                          args: [streak.currentStreak.toString()],
                        ),
                        style: AppTextStyles.font12Bold.copyWith(
                          color: AppColors.warningOrange,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          hSpace(20),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: effectiveProgress,
              minHeight: 10.h,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.brandPrimary,
              ),
            ),
          ),
          hSpace(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  isMaxTier
                      ? 'points.maxTier'.tr(context: context)
                      : 'points.nextLevel'.tr(
                          context: context,
                          args: [
                            (level.nextLevelPoints! - level.currentPoints)
                                .toString(),
                          ],
                        ),
                  style: AppTextStyles.font12Medium.copyWith(
                    color: isMaxTier
                        ? AppColors.brandPrimary
                        : AppColors.textSecondary,
                  ),
                ),
              ),
              Text(
                isMaxTier || level.nextLevelPoints == null
                    ? '100%'
                    : '${level.currentPoints} / ${level.nextLevelPoints}',
                textDirection: ui.TextDirection.ltr,
                style: AppTextStyles.font12Bold.copyWith(
                  color: AppColors.brandPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
