import 'package:flutter/material.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/employee/presentation/widgets/employee_nav_bar_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/customer_visits/admin_customer_visits_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/locations/admin_branches_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/locations/admin_customers_cubit.dart';
import 'package:check_point_v2/features/admin/presentation/screens/admin_locations_screen.dart';
import 'employee_clock_screen.dart';
import 'employee_home_screen.dart';
import 'package:check_point_v2/features/leaves/presentation/screens/leaves_dashboard_screen.dart';
import 'employee_settings_screen.dart';

class EmployeeMainScreen extends StatefulWidget {
  const EmployeeMainScreen({super.key});

  @override
  State<EmployeeMainScreen> createState() => _EmployeeMainScreenState();
}

class _EmployeeMainScreenState extends State<EmployeeMainScreen> {
  int _selectedIndex = 0;
  late final List<NavBarItemData> _items;
  late final List<WidgetBuilder> _screenBuilders;

  @override
  void initState() {
    super.initState();
    final storage = sl<AuthSessionStorage>();
    final hasCustomers = storage.isFeatureEnabled('customer_visits');
    final hasLeaves = storage.isFeatureEnabled('leave');

    final items = <NavBarItemData>[
      const NavBarItemData(
        icon: Icons.home_outlined,
        labelKey: 'employee.nav.home',
      ),
    ];
    final builders = <WidgetBuilder>[(_) => const EmployeeHomeScreen()];

    if (hasCustomers) {
      items.add(
        const NavBarItemData(
          icon: Icons.groups_outlined,
          labelKey: 'employee.nav.customers',
        ),
      );
      builders.add(
        (_) => MultiBlocProvider(
          providers: [
            BlocProvider<AdminCustomersCubit>(
              create: (_) => sl<AdminCustomersCubit>()..load(type: 'Customer'),
            ),
            BlocProvider<AdminCustomerVisitsCubit>(
              create: (_) => sl<AdminCustomerVisitsCubit>()..loadAllVisits(),
            ),
            BlocProvider<AdminBranchesCubit>(
              create: (_) => sl<AdminBranchesCubit>()..load(),
            ),
          ],
          child: const AdminLocationsScreen(),
        ),
      );
    }

    items.add(
      const NavBarItemData(
        icon: Icons.access_time_rounded,
        labelKey: 'employee.nav.clock',
      ),
    );
    builders.add((_) => const EmployeeClockScreen());

    if (hasLeaves) {
      items.add(
        const NavBarItemData(
          icon: Icons.calendar_today_outlined,
          labelKey: 'employee.nav.leaves',
        ),
      );
      builders.add((_) => const LeavesDashboardScreen());
    }

    items.add(
      const NavBarItemData(
        icon: Icons.settings_outlined,
        labelKey: 'employee.nav.settings',
      ),
    );
    builders.add((_) => const EmployeeSettingsScreen());

    _items = items;
    _screenBuilders = builders;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_selectedIndex != 0) {
          setState(() => _selectedIndex = 0);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: LazyIndexedStack(
          index: _selectedIndex,
          itemCount: _screenBuilders.length,
          itemBuilder: (ctx, index) => _screenBuilders[index](ctx),
        ),
        bottomNavigationBar: EmployeeNavBarWidget(
          items: _items,
          selectedIndex: _selectedIndex,
          onTabSelected: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}
