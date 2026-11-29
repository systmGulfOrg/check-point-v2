import 'package:check_point_v2/features/leaves/data/models/leave_balance_model.dart';
import 'package:check_point_v2/features/leaves/presentation/leave_request_labels.dart';
import 'package:flutter_test/flutter_test.dart';

LeaveBalanceModel balance(String name, int allocated, int remaining) =>
    LeaveBalanceModel(
      id: name,
      leaveTypeId: name,
      leaveTypeName: name,
      year: 2026,
      totalAllocated: allocated,
      usedBalance: allocated - remaining,
      remainingBalance: remaining,
      carriedOver: 0,
    );

void main() {
  group('headlineLeaveBalance', () {
    test('picks annual leave by its Arabic name', () {
      final picked = headlineLeaveBalance([
        balance('اجازه عرضه', 4, 4),
        balance('الإجازة السنوية', 7, 7),
      ]);
      expect(picked?.remainingBalance, 7);
    });

    test('picks annual leave by its English name', () {
      final picked = headlineLeaveBalance([
        balance('Casual Leave', 7, 7),
        balance('Annual Leave', 21, 18),
      ]);
      expect(picked?.remainingBalance, 18);
    });

    test('falls back to the largest allocation', () {
      final picked = headlineLeaveBalance([
        balance('Casual', 7, 5),
        balance('Vacation', 30, 12),
      ]);
      expect(picked?.remainingBalance, 12);
    });

    test('is null when there are no balances', () {
      expect(headlineLeaveBalance(const []), isNull);
    });
  });
}
