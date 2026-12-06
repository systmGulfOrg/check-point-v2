import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:check_point_v2/core/core.dart';
import '../cubit/ai_settings_cubit.dart';
import '../cubit/ai_settings_state.dart';

/// The assistant on/off row, with its status or the last error under it.
class AiSettingsToggleBlocBuilderWidget extends StatelessWidget {
  const AiSettingsToggleBlocBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AiSettingsCubit, AiSettingsState>(
      builder: (context, state) {
        final enabled = state.settings?.enabled ?? false;
        final error = state.error;
        return Skeletonizer(
          enabled: state.loading,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: AppColors.softBrandBackground,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.auto_awesome_outlined,
                    size: 20.r,
                    color: AppColors.brandPrimary,
                  ),
                ),
                wSpace(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (enabled
                                ? 'admin.settings.aiOn'
                                : 'admin.settings.aiOff')
                            .tr(context: context),
                        style: AppTextStyles.font14Bold,
                      ),
                      Text(
                        error?.tr(context: context) ??
                            'admin.settings.aiHint'.tr(context: context),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: error == null
                              ? AppColors.textSecondary
                              : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
                if (error != null && state.settings == null)
                  TextButton(
                    onPressed: () => context.read<AiSettingsCubit>().load(),
                    child: Text('common.retry'.tr(context: context)),
                  )
                else
                  Switch(
                    value: enabled,
                    activeThumbColor: AppColors.brandPrimary,
                    onChanged: state.saving || state.settings == null
                        ? null
                        : (v) =>
                              context.read<AiSettingsCubit>().save(enabled: v),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
