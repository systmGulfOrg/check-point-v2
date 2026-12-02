import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:check_point_v2/features/admin/data/models/employee/employee_model.dart';
import 'package:check_point_v2/features/admin/data/models/locations/customer_visit_model.dart';
import 'package:check_point_v2/features/employee/presentation/cubit/attendance/employee_attendance_cubit.dart';
import 'package:check_point_v2/features/employee/presentation/widgets/employee_today_action_widget.dart';

Widget _wrap(Widget child) {
  return EasyLocalization(
    supportedLocales: const [Locale('en')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: Builder(
      builder: (context) => ScreenUtilPlusInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          home: Scaffold(body: child),
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('hides customer check-in button when no visits exist today', (
    tester,
  ) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        _wrap(
          EmployeeTodayActionWidget(
            isCheckedIn: false,
            hasCheckedOut: true,
            isTodayHoliday: false,
            isTodayWeeklyOff: false,
            hasTodayCustomerVisits: false,
            onToggleCheckInOut: () {},
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey<String>('today_customer_checkin_btn')),
      findsNothing,
    );
  });

  testWidgets('shows customer check-in button when visits exist today', (
    tester,
  ) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        _wrap(
          EmployeeTodayActionWidget(
            isCheckedIn: false,
            hasCheckedOut: true,
            isTodayHoliday: false,
            isTodayWeeklyOff: false,
            hasTodayCustomerVisits: true,
            onToggleCheckInOut: () {},
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey<String>('today_customer_checkin_btn')),
      findsOneWidget,
    );
  });

  test(
    'filterTodayVisitsForEmployee keeps active visits assigned to employee today',
    () {
      final now = DateTime(2026, 12, 2);
      const profile = EmployeeModel(id: 'emp-1', name: 'Osama Mahmoud');
      final visits = [
        const CustomerVisitModel(
          id: 'v-today-active',
          visitDate: '2026-12-02',
          status: 'pending',
          attendees: ['emp-1'],
        ),
        const CustomerVisitModel(
          id: 'v-today-cancelled',
          visitDate: '2026-12-02',
          status: 'cancelled',
          attendees: ['emp-1'],
        ),
        const CustomerVisitModel(
          id: 'v-yesterday',
          visitDate: '2026-12-01',
          status: 'pending',
          attendees: ['emp-1'],
        ),
        const CustomerVisitModel(
          id: 'v-other-emp',
          visitDate: '2026-12-02',
          status: 'pending',
          attendees: ['emp-999'],
        ),
      ];

      final filtered = EmployeeAttendanceCubit.filterTodayVisitsForEmployee(
        visits,
        profile,
        now: now,
      );
      expect(filtered.map((v) => v.id).toList(), ['v-today-active']);
    },
  );
}
