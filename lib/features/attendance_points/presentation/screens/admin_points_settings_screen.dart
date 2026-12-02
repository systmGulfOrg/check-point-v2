import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:check_point_v2/core/core.dart';
import '../widgets/admin_points_settings_bloc_builder_widget.dart';

class AdminPointsSettingsScreen extends StatelessWidget {
  const AdminPointsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        title: Text(
          'points.admin.settingsTitle'.tr(context: context),
          style: AppTextStyles.font18Bold,
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: const SafeArea(child: AdminPointsSettingsBlocBuilderWidget()),
    );
  }
}
