import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';

class AdminPointsSettingNumberFieldWidget extends StatelessWidget {
  const AdminPointsSettingNumberFieldWidget({
    required this.labelKey,
    required this.controller,
    super.key,
  });

  final String labelKey;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final label = labelKey.tr(context: context);
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          hSpace(6),
          CustomTextFormField(
            controller: controller,
            hintText: label,
            keyboardType: TextInputType.number,
            validator: (v) {
              if (v == null || int.tryParse(v.trim()) == null) {
                return 'points.admin.invalidNumber'.tr(context: context);
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
