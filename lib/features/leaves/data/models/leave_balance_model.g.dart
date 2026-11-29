// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaveBalanceModelImpl _$$LeaveBalanceModelImplFromJson(
  Map<String, dynamic> json,
) => _$LeaveBalanceModelImpl(
  id: json['id'] as String,
  leaveTypeId: json['leaveTypeId'] as String,
  leaveTypeName: json['leaveTypeName'] as String,
  year: (json['year'] as num).toInt(),
  totalAllocated: (json['totalAllocated'] as num).toInt(),
  usedBalance: (json['usedBalance'] as num).toInt(),
  remainingBalance: (json['remainingBalance'] as num).toInt(),
  carriedOver: (json['carriedOver'] as num).toInt(),
  pendingBalance: (json['pendingBalance'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$LeaveBalanceModelImplToJson(
  _$LeaveBalanceModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'leaveTypeId': instance.leaveTypeId,
  'leaveTypeName': instance.leaveTypeName,
  'year': instance.year,
  'totalAllocated': instance.totalAllocated,
  'usedBalance': instance.usedBalance,
  'remainingBalance': instance.remainingBalance,
  'carriedOver': instance.carriedOver,
  'pendingBalance': instance.pendingBalance,
};

_$LeaveBalanceResponseModelImpl _$$LeaveBalanceResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$LeaveBalanceResponseModelImpl(
  value: json['value'] == null
      ? null
      : LeaveBalanceSummaryModel.fromJson(
          json['value'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$LeaveBalanceResponseModelImplToJson(
  _$LeaveBalanceResponseModelImpl instance,
) => <String, dynamic>{'value': instance.value};

_$LeaveBalanceSummaryModelImpl _$$LeaveBalanceSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$LeaveBalanceSummaryModelImpl(
  year: (json['year'] as num).toInt(),
  balances:
      (json['balances'] as List<dynamic>?)
          ?.map((e) => LeaveBalanceRowModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LeaveBalanceRowModel>[],
);

Map<String, dynamic> _$$LeaveBalanceSummaryModelImplToJson(
  _$LeaveBalanceSummaryModelImpl instance,
) => <String, dynamic>{'year': instance.year, 'balances': instance.balances};

_$LeaveBalanceRowModelImpl _$$LeaveBalanceRowModelImplFromJson(
  Map<String, dynamic> json,
) => _$LeaveBalanceRowModelImpl(
  leaveTypeId: json['leaveTypeId'] as String,
  typeName: json['typeName'] as String,
  entitlement: (json['entitlement'] as num?)?.toInt(),
  carriedOver: (json['carriedOver'] as num?)?.toInt() ?? 0,
  used: (json['used'] as num?)?.toInt() ?? 0,
  pending: (json['pending'] as num?)?.toInt() ?? 0,
  remaining: (json['remaining'] as num?)?.toInt(),
);

Map<String, dynamic> _$$LeaveBalanceRowModelImplToJson(
  _$LeaveBalanceRowModelImpl instance,
) => <String, dynamic>{
  'leaveTypeId': instance.leaveTypeId,
  'typeName': instance.typeName,
  'entitlement': instance.entitlement,
  'carriedOver': instance.carriedOver,
  'used': instance.used,
  'pending': instance.pending,
  'remaining': instance.remaining,
};
