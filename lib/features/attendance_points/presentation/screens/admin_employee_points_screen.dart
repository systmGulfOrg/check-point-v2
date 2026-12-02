import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../cubit/points_cubit.dart';
import '../widgets/admin_employee_points_bloc_builder_widget.dart';

class AdminEmployeePointsScreen extends StatelessWidget {
  const AdminEmployeePointsScreen({required this.employeeId, super.key});

  final String employeeId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        title: Text(
          'admin.points.employeeDetails'.tr(context: context),
          style: AppTextStyles.font18Bold,
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'points.admin.reconcile'.tr(context: context),
            icon: const Icon(Icons.sync_rounded),
            onPressed: () async {
              final cubit = context.read<PointsCubit>();
              final res = await cubit.reconcileEmployee(employeeId);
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
          ),
        ],
      ),
      body: RefreshIndicator(
        color: AppColors.brandPrimary,
        onRefresh: () => context.read<PointsCubit>().loadAllPointsData(
          employeeId: employeeId,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.r),
          child: AdminEmployeePointsBlocBuilderWidget(employeeId: employeeId),
        ),
      ),
    );
  }
}
