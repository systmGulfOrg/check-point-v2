import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../cubit/admin_points_cubit.dart';
import '../widgets/admin_points_bloc_builder_widget.dart';

class AdminPointsScreen extends StatefulWidget {
  const AdminPointsScreen({super.key});

  @override
  State<AdminPointsScreen> createState() => _AdminPointsScreenState();
}

class _AdminPointsScreenState extends State<AdminPointsScreen> {
  late final TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        title: Text(
          'admin.points.title'.tr(context: context),
          style: AppTextStyles.font18Bold,
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'points.admin.reconcile'.tr(context: context),
            onPressed: () async {
              final cubit = context.read<AdminPointsCubit>();
              final res = await cubit.reconcileAll();
              if (!context.mounted) return;
              if (res.errorKey != null) {
                CustomSnackBar.showError(
                  context,
                  message: res.errorKey!.tr(context: context),
                );
              } else {
                CustomSnackBar.showSuccess(
                  context,
                  message: 'points.admin.reconcileDone'.tr(
                    context: context,
                    args: ['${res.processedDays ?? 0}'],
                  ),
                );
              }
            },
            icon: const Icon(Icons.sync_rounded),
          ),
          IconButton(
            tooltip: 'points.admin.settingsTitle'.tr(context: context),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.adminPointsSettings),
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: AppColors.brandPrimary,
        onRefresh: context.read<AdminPointsCubit>().loadEmployees,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'admin.points.subtitle'.tr(context: context),
                style: AppTextStyles.font13Regular,
              ),
              hSpace(12),
              CustomTextFormField(
                controller: searchController,
                hintText: 'admin.points.searchHint'.tr(context: context),
                onChanged: (value) {
                  unawaited(
                    context.read<AdminPointsCubit>().loadEmployees(
                      search: value,
                    ),
                  );
                },
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 20.r,
                  color: AppColors.placeholder,
                ),
              ),
              hSpace(16),
              AdminPointsBlocBuilderWidget(
                onEmployeeTap: (employeeId) => Navigator.pushNamed(
                  context,
                  AppRoutes.adminEmployeePoints,
                  arguments: employeeId,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
