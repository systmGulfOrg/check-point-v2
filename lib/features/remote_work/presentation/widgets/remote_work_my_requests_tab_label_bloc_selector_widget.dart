import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/remote_work_cubit.dart';
import '../cubit/remote_work_state.dart';

/// "My requests (3)": the tab label with the number of the user's requests.
class RemoteWorkMyRequestsTabLabelBlocSelectorWidget extends StatelessWidget {
  const RemoteWorkMyRequestsTabLabelBlocSelectorWidget({
    required this.employeeId,
    super.key,
  });

  final String employeeId;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<RemoteWorkCubit, RemoteWorkState, int>(
      selector: (state) => state.maybeWhen(
        success: (_, requests) =>
            requests.where((r) => r.employeeId == employeeId).length,
        orElse: () => 0,
      ),
      builder: (context, count) {
        final label = 'remoteWork.myRequests'.tr(context: context);
        return Text(count > 0 ? '$label ($count)' : label);
      },
    );
  }
}
