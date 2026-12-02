import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_state.dart';

class AdminManualPermitBlocBuilderWidget extends StatelessWidget {
  const AdminManualPermitBlocBuilderWidget({required this.builder, super.key});

  final Widget Function(
    BuildContext context, {
    required List<EmployeeModel> employees,
    required bool isLoading,
    required bool isSubmitting,
    required String? errorKey,
  })
  builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminManualPermitCubit, AdminManualPermitState>(
      builder: (context, state) => switch (state) {
        AdminManualPermitLoadingEmployees() => builder(
          context,
          employees: const [],
          isLoading: true,
          isSubmitting: false,
          errorKey: null,
        ),
        AdminManualPermitReady(:final employees, :final isSubmitting) =>
          builder(
            context,
            employees: employees,
            isLoading: false,
            isSubmitting: isSubmitting,
            errorKey: null,
          ),
        AdminManualPermitError(:final messageKey) => builder(
          context,
          employees: const [],
          isLoading: false,
          isSubmitting: false,
          errorKey: messageKey,
        ),
        _ => builder(
          context,
          employees: context.read<AdminManualPermitCubit>().cachedEmployees,
          isLoading: false,
          isSubmitting: false,
          errorKey: null,
        ),
      },
    );
  }
}
