import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:check_point_v2/features/leaves/presentation/cubit/leaves_cubit.dart';
import 'package:check_point_v2/features/leaves/presentation/cubit/leaves_state.dart';
import 'package:check_point_v2/features/leaves/presentation/leave_request_labels.dart';
import 'employee_home_stats_row_widget.dart';

/// Home stats with the real remaining leave (the same server-computed
/// balances as the leave screen), kept while a request is being submitted.
class EmployeeHomeStatsRowBlocBuilderWidget extends StatelessWidget {
  const EmployeeHomeStatsRowBlocBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeavesCubit, LeavesState>(
      buildWhen: (_, current) =>
          current.maybeWhen(success: (_, _, _) => true, orElse: () => false),
      builder: (context, state) {
        final balance = state.maybeWhen(
          success: (balances, _, _) => headlineLeaveBalance(balances),
          orElse: () => null,
        );
        return EmployeeHomeStatsRowWidget(
          leaveBalance: balance?.remainingBalance,
        );
      },
    );
  }
}
