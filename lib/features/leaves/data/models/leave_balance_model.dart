import 'package:freezed_annotation/freezed_annotation.dart';

part 'leave_balance_model.freezed.dart';
part 'leave_balance_model.g.dart';

/// One leave type's balance as the screens show it.
@freezed
class LeaveBalanceModel with _$LeaveBalanceModel {
  const factory LeaveBalanceModel({
    required String id,
    required String leaveTypeId,
    required String leaveTypeName,
    required int year,
    required int totalAllocated,
    required int usedBalance,
    required int remainingBalance,
    required int carriedOver,
    @Default(0) int pendingBalance,
  }) = _LeaveBalanceModel;

  factory LeaveBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceModelFromJson(json);
}

/// `GET /api/v2/leave-balance` envelope.
@freezed
class LeaveBalanceResponseModel with _$LeaveBalanceResponseModel {
  const factory LeaveBalanceResponseModel({LeaveBalanceSummaryModel? value}) =
      _LeaveBalanceResponseModel;

  factory LeaveBalanceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceResponseModelFromJson(json);
}

@freezed
class LeaveBalanceSummaryModel with _$LeaveBalanceSummaryModel {
  const factory LeaveBalanceSummaryModel({
    required int year,
    @Default(<LeaveBalanceRowModel>[]) List<LeaveBalanceRowModel> balances,
  }) = _LeaveBalanceSummaryModel;

  factory LeaveBalanceSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceSummaryModelFromJson(json);
}

/// Server-computed balance: entitlement + carried over − approved days.
/// `entitlement`/`remaining` are null for types without a yearly limit.
@freezed
class LeaveBalanceRowModel with _$LeaveBalanceRowModel {
  const factory LeaveBalanceRowModel({
    required String leaveTypeId,
    required String typeName,
    int? entitlement,
    @Default(0) int carriedOver,
    @Default(0) int used,
    @Default(0) int pending,
    int? remaining,
  }) = _LeaveBalanceRowModel;

  factory LeaveBalanceRowModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceRowModelFromJson(json);
}
