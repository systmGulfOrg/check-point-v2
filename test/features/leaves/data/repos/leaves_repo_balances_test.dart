import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:check_point_v2/core/auth/auth_session_storage.dart';
import 'package:check_point_v2/features/leaves/data/apis/leaves_api_service.dart';
import 'package:check_point_v2/features/leaves/data/models/leave_balance_model.dart';
import 'package:check_point_v2/features/leaves/data/repos/leaves_repo_impl.dart';

class _FakeApi implements LeavesApiService {
  LeaveBalanceResponseModel? response;
  Object? error;
  int? requestedYear;

  @override
  Future<LeaveBalanceResponseModel> getLeaveBalances({
    required int year,
  }) async {
    requestedYear = year;
    if (error != null) throw error!;
    return response!;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeStorage implements AuthSessionStorage {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeApi api;
  late LeavesRepoImpl repo;

  setUp(() {
    api = _FakeApi();
    repo = LeavesRepoImpl(api: api, sessionStorage: _FakeStorage());
  });

  test('maps the server-computed balance, including pending days', () async {
    api.response = LeaveBalanceResponseModel.fromJson({
      'value': {
        'year': 2026,
        'balances': [
          {
            'leaveTypeId': 'a',
            'typeName': 'Annual Leave',
            'entitlement': 20,
            'carriedOver': 0,
            'used': 2,
            'pending': 1,
            'remaining': 18,
          },
          {
            'leaveTypeId': 'c',
            'typeName': 'Casual Leave',
            'entitlement': 7,
            'used': 1,
            'pending': 0,
            'remaining': 6,
          },
          // No yearly limit and nothing taken: hidden.
          {
            'leaveTypeId': 's',
            'typeName': 'Sick',
            'entitlement': 0,
            'used': 0,
            'pending': 0,
            'remaining': 0,
          },
          {
            'leaveTypeId': 'u',
            'typeName': 'Unpaid',
            'entitlement': null,
            'used': 0,
            'pending': 0,
            'remaining': null,
          },
        ],
      },
    });

    final result = await repo.getLeaveBalances();
    final rows = result.when(
      success: (r) => r,
      failure: (_) => <LeaveBalanceModel>[],
    );

    expect(api.requestedYear, DateTime.now().year);
    expect(rows.map((r) => r.leaveTypeId), ['a', 'c']);
    expect(rows.first.totalAllocated, 20);
    expect(rows.first.usedBalance, 2);
    expect(rows.first.remainingBalance, 18);
    expect(rows.first.pendingBalance, 1);
  });

  test(
    'returns a failure instead of made-up numbers when the call fails',
    () async {
      api.error = DioException(
        requestOptions: RequestOptions(path: '/api/v2/leave-balance'),
      );
      final result = await repo.getLeaveBalances();
      expect(result.when(success: (_) => false, failure: (_) => true), isTrue);
    },
  );
}
