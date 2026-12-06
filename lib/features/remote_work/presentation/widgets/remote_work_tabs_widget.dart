import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:check_point_v2/core/core.dart';
import 'remote_work_bloc_builder_widget.dart';
import 'remote_work_my_requests_bloc_builder_widget.dart';
import 'remote_work_my_requests_tab_label_bloc_selector_widget.dart';

class RemoteWorkTabsWidget extends StatelessWidget {
  const RemoteWorkTabsWidget({
    required this.isAdmin,
    required this.canReview,
    required this.canRequest,
    this.currentEmployeeId,
    this.assignedPolicyId,
    this.availablePolicyTypes,
    this.showOnsite = true,
    this.showRemote = true,
    this.showHybrid = true,
    super.key,
  });

  final bool isAdmin;
  final bool canReview;
  final bool canRequest;
  final String? currentEmployeeId;
  final String? assignedPolicyId;
  final Set<String>? availablePolicyTypes;
  final bool showOnsite;
  final bool showRemote;
  final bool showHybrid;

  @override
  Widget build(BuildContext context) {
    final tabs = <Tab>[];
    final views = <Widget>[];

    if (showOnsite &&
        (availablePolicyTypes == null ||
            availablePolicyTypes!.contains('onsite'))) {
      tabs.add(Tab(text: 'remoteWork.tab.onsite'.tr(context: context)));
      views.add(
        RemoteWorkBlocBuilderWidget(
          isAdmin: isAdmin,
          canReview: canReview,
          canRequest: canRequest,
          currentEmployeeId: currentEmployeeId,
          assignedPolicyId: assignedPolicyId,
          policyType: 'onsite',
        ),
      );
    }
    if (showRemote &&
        (availablePolicyTypes == null ||
            availablePolicyTypes!.contains('remote'))) {
      tabs.add(Tab(text: 'remoteWork.tab.remote'.tr(context: context)));
      views.add(
        RemoteWorkBlocBuilderWidget(
          isAdmin: isAdmin,
          canReview: canReview,
          canRequest: canRequest,
          currentEmployeeId: currentEmployeeId,
          assignedPolicyId: assignedPolicyId,
          policyType: 'remote',
        ),
      );
    }
    if (showHybrid &&
        (availablePolicyTypes == null ||
            availablePolicyTypes!.contains('hybrid'))) {
      tabs.add(Tab(text: 'remoteWork.tab.hybrid'.tr(context: context)));
      views.add(
        RemoteWorkBlocBuilderWidget(
          isAdmin: isAdmin,
          canReview: canReview,
          canRequest: canRequest,
          currentEmployeeId: currentEmployeeId,
          assignedPolicyId: assignedPolicyId,
          policyType: 'hybrid',
        ),
      );
    }

    // The user's own requests come last, so the policies open first.
    final employeeId = currentEmployeeId;
    if (employeeId != null && employeeId.isNotEmpty) {
      tabs.add(
        Tab(
          child: RemoteWorkMyRequestsTabLabelBlocSelectorWidget(
            employeeId: employeeId,
          ),
        ),
      );
      views.add(RemoteWorkMyRequestsBlocBuilderWidget(employeeId: employeeId));
    }

    if (tabs.isEmpty) return const SizedBox.shrink();

    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          if (tabs.length > 1)
            TabBar(
              labelColor: AppColors.brandPrimary,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.brandPrimary,
              tabs: tabs,
            ),
          Expanded(
            child: tabs.length == 1 ? views.first : TabBarView(children: views),
          ),
        ],
      ),
    );
  }
}
