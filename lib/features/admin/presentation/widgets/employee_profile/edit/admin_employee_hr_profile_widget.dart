import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/admin/data/models/employee/employee_hr_profile.dart';

class AdminEmployeeHrProfileWidget extends StatelessWidget {
  const AdminEmployeeHrProfileWidget({
    required this.profile,
    required this.onChanged,
    super.key,
  });

  final EmployeeHrProfile profile;
  final ValueChanged<EmployeeHrProfile> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'admin.employeeHr.employmentArrangement'.tr(context: context),
          style: AppTextStyles.font13SemiBold.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        hSpace(8),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(
              value: EmployeeHrProfile.fullTime,
              label: Text('admin.employeeHr.fullTime'.tr(context: context)),
            ),
            ButtonSegment(
              value: EmployeeHrProfile.partTime,
              label: Text('admin.employeeHr.partTime'.tr(context: context)),
            ),
            ButtonSegment(
              value: EmployeeHrProfile.withoutContract,
              label: Text(
                'admin.employeeHr.withoutContract'.tr(context: context),
              ),
            ),
          ],
          selected: {profile.employmentArrangement},
          onSelectionChanged: (selected) => onChanged(
            profile.copyWith(employmentArrangement: selected.first),
          ),
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(AppTextStyles.font11Medium),
            padding: WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
            ),
          ),
        ),
        hSpace(16),
        Text(
          'admin.employeeHr.insurance'.tr(context: context),
          style: AppTextStyles.font13SemiBold.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        hSpace(4),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.medicalInsurance'.tr(context: context),
          value: profile.medicalInsurance,
          icon: Icons.health_and_safety_outlined,
          onChanged: (value) =>
              onChanged(profile.copyWith(medicalInsurance: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.socialInsurance'.tr(context: context),
          value: profile.socialInsurance,
          icon: Icons.account_balance_outlined,
          onChanged: (value) =>
              onChanged(profile.copyWith(socialInsurance: value)),
        ),
        hSpace(12),
        Text(
          'admin.employeeHr.employeeDocuments'.tr(context: context),
          style: AppTextStyles.font13SemiBold.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        hSpace(4),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.idCard'.tr(context: context),
          value: profile.idCard,
          icon: Icons.badge_outlined,
          onChanged: (value) => onChanged(profile.copyWith(idCard: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.birthCertificate'.tr(context: context),
          value: profile.birthCertificate,
          icon: Icons.cake_outlined,
          onChanged: (value) =>
              onChanged(profile.copyWith(birthCertificate: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.graduationCertificate'.tr(context: context),
          value: profile.graduationCertificate,
          icon: Icons.school_outlined,
          onChanged: (value) =>
              onChanged(profile.copyWith(graduationCertificate: value)),
        ),
        hSpace(12),
        Text(
          'admin.employeeHr.sentDocuments'.tr(context: context),
          style: AppTextStyles.font13SemiBold.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        hSpace(4),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.jobOffer'.tr(context: context),
          value: profile.jobOffer,
          icon: Icons.mark_email_read_outlined,
          onChanged: (value) => onChanged(profile.copyWith(jobOffer: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.jobRole'.tr(context: context),
          value: profile.jobRole,
          icon: Icons.work_outline,
          onChanged: (value) => onChanged(profile.copyWith(jobRole: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.companyPolicy'.tr(context: context),
          value: profile.companyPolicy,
          icon: Icons.menu_book_outlined,
          onChanged: (value) =>
              onChanged(profile.copyWith(companyPolicy: value)),
        ),
        AdminEmployeeHrSwitchTileWidget(
          title: 'admin.employeeHr.nda'.tr(context: context),
          value: profile.nda,
          icon: Icons.lock_outline,
          onChanged: (value) => onChanged(profile.copyWith(nda: value)),
        ),
      ],
    );
  }
}

class AdminEmployeeHrSwitchTileWidget extends StatelessWidget {
  const AdminEmployeeHrSwitchTileWidget({
    required this.title,
    required this.value,
    required this.icon,
    required this.onChanged,
    super.key,
  });

  final String title;
  final bool value;
  final IconData icon;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      dense: true,
      secondary: Icon(icon, size: 21.r, color: AppColors.textSecondary),
      title: Text(title, style: AppTextStyles.font12Medium),
      value: value,
      activeTrackColor: AppColors.brandPrimary,
      onChanged: onChanged,
    );
  }
}
