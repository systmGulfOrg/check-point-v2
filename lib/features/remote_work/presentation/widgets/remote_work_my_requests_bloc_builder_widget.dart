import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:check_point_v2/core/core.dart';
import '../../data/models/remote_work_request_model.dart';
import '../cubit/remote_work_cubit.dart';
import '../cubit/remote_work_state.dart';
import 'remote_work_my_requests_card_widget.dart';

/// "My requests" tab: the signed-in user's own work place requests.
class RemoteWorkMyRequestsBlocBuilderWidget extends StatelessWidget {
  const RemoteWorkMyRequestsBlocBuilderWidget({
    required this.employeeId,
    super.key,
  });

  final String employeeId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteWorkCubit, RemoteWorkState>(
      builder: (context, state) => state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => Skeletonizer(
          enabled: true,
          child: ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              RemoteWorkMyRequestsCardWidget(
                requests: const [
                  RemoteWorkRequestModel(
                    id: '1',
                    employeeId: '',
                    requestDate: '2026-01-01',
                    status: 'Pending',
                  ),
                  RemoteWorkRequestModel(
                    id: '2',
                    employeeId: '',
                    requestDate: '2026-01-02',
                    status: 'Approved',
                  ),
                ],
                onDelete: (_) {},
              ),
            ],
          ),
        ),
        error: (messageKey) => AppErrorStateWidget(
          messageKey: messageKey,
          onRetry: () => context.read<RemoteWorkCubit>().load(),
        ),
        success: (_, requests) {
          final mine = requests
              .where((r) => r.employeeId == employeeId)
              .toList();
          if (mine.isEmpty) {
            return const Center(
              child: AppMessageWidget(
                messageKey: 'remoteWork.noMyRequests',
                icon: Icons.event_note_outlined,
              ),
            );
          }
          return RefreshIndicator(
            color: AppColors.brandPrimary,
            onRefresh: context.read<RemoteWorkCubit>().load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              children: [
                RemoteWorkMyRequestsCardWidget(
                  requests: mine,
                  onDelete: (id) =>
                      context.read<RemoteWorkCubit>().deleteRequest(id: id),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
