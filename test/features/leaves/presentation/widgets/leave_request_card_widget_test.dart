import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:check_point_v2/features/leaves/data/models/leave_request_model.dart';
import 'package:check_point_v2/features/leaves/presentation/leave_request_labels.dart';
import 'package:check_point_v2/features/leaves/presentation/widgets/leave_request_card_widget.dart';

LeaveRequestModel _request(String status) => LeaveRequestModel(
  id: '1',
  leaveTypeId: 't',
  leaveTypeName: 'Casual Leave',
  employeeId: 'e',
  startDate: DateTime(2026, 11, 5),
  endDate: DateTime(2026, 11, 5),
  totalDays: 1,
  status: status,
);

Future<void> _pump(WidgetTester tester, String status) => tester.pumpWidget(
  ScreenUtilPlusInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: Scaffold(
        body: LeaveRequestCardWidget(
          request: _request(status),
          onDelete: () {},
        ),
      ),
    ),
  ),
);

void main() {
  setUpAll(() => initializeDateFormatting());

  group('isPendingLeaveStatus', () {
    test('only undecided requests are pending', () {
      for (final s in ['Pending', 'PendingHR', 'pendingManager']) {
        expect(isPendingLeaveStatus(s), isTrue, reason: s);
      }
      for (final s in [
        'Approved',
        'Rejected',
        'RejectedByManager',
        'Cancelled',
      ]) {
        expect(isPendingLeaveStatus(s), isFalse, reason: s);
      }
    });
  });

  group('LeaveRequestCardWidget delete icon', () {
    testWidgets('is shown for a pending request', (tester) async {
      await _pump(tester, 'Pending');
      expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
    });

    testWidgets('is hidden for an approved request', (tester) async {
      await _pump(tester, 'Approved');
      expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);
    });

    testWidgets('is hidden for a rejected request', (tester) async {
      await _pump(tester, 'RejectedByManager');
      expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);
    });
  });
}
