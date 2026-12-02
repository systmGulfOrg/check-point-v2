import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:check_point_v2/core/core.dart';
import '../cubit/admin_points_settings_cubit.dart';
import '../cubit/admin_points_settings_state.dart';
import 'admin_points_settings_form_widget.dart';

class AdminPointsSettingsBlocBuilderWidget extends StatelessWidget {
  const AdminPointsSettingsBlocBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminPointsSettingsCubit, AdminPointsSettingsState>(
      builder: (context, state) => switch (state) {
        AdminPointsSettingsInitial() || AdminPointsSettingsLoading() =>
          const Center(
            child: CircularProgressIndicator(color: AppColors.brandPrimary),
          ),
        AdminPointsSettingsError(:final messageKey) => AppErrorStateWidget(
          messageKey: messageKey,
          onRetry: context.read<AdminPointsSettingsCubit>().load,
        ),
        AdminPointsSettingsLoaded(:final settings) ||
        AdminPointsSettingsSaved(:final settings) =>
          AdminPointsSettingsFormWidget(settings: settings, isSaving: false),
        AdminPointsSettingsSaving(:final settings) =>
          AdminPointsSettingsFormWidget(settings: settings, isSaving: true),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
