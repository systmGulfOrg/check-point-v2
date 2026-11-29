// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LeaveRequestModel _$LeaveRequestModelFromJson(Map<String, dynamic> json) {
  return _LeaveRequestModel.fromJson(json);
}

/// @nodoc
mixin _$LeaveRequestModel {
  String get id => throw _privateConstructorUsedError;
  String get leaveTypeId => throw _privateConstructorUsedError;
  String? get leaveTypeName => throw _privateConstructorUsedError;
  String get employeeId => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  int get totalDays => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  String? get attachmentUrl => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get directManagerId => throw _privateConstructorUsedError;
  String? get directManagerName => throw _privateConstructorUsedError;
  bool? get hasDirectManager => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  List<dynamic>? get timeline => throw _privateConstructorUsedError;
  String? get managerId => throw _privateConstructorUsedError;
  String? get managerName => throw _privateConstructorUsedError;
  DateTime? get managerActionAt => throw _privateConstructorUsedError;
  String? get managerRejectionReason => throw _privateConstructorUsedError;
  String? get hrId => throw _privateConstructorUsedError;
  String? get hrName => throw _privateConstructorUsedError;
  DateTime? get hrActionAt => throw _privateConstructorUsedError;
  String? get hrRejectionReason => throw _privateConstructorUsedError;
  String? get secondManagerId => throw _privateConstructorUsedError;
  String? get secondManagerName => throw _privateConstructorUsedError;
  DateTime? get secondManagerActionAt => throw _privateConstructorUsedError;
  bool? get awaitingSecondManager => throw _privateConstructorUsedError;
  String? get holdingUntil => throw _privateConstructorUsedError;
  bool? get isHoldingActive => throw _privateConstructorUsedError;
  int? get holdingRemainingMinutes => throw _privateConstructorUsedError;
  String? get adminObjectionNote => throw _privateConstructorUsedError;
  String? get adminObjectionBy => throw _privateConstructorUsedError;
  String? get adminObjectionAt => throw _privateConstructorUsedError;
  bool? get adminsObserverOnly => throw _privateConstructorUsedError;
  String? get leaveWorkflow => throw _privateConstructorUsedError;

  /// Serializes this LeaveRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaveRequestModelCopyWith<LeaveRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaveRequestModelCopyWith<$Res> {
  factory $LeaveRequestModelCopyWith(
    LeaveRequestModel value,
    $Res Function(LeaveRequestModel) then,
  ) = _$LeaveRequestModelCopyWithImpl<$Res, LeaveRequestModel>;
  @useResult
  $Res call({
    String id,
    String leaveTypeId,
    String? leaveTypeName,
    String employeeId,
    DateTime startDate,
    DateTime endDate,
    int totalDays,
    String status,
    String? reason,
    String? attachmentUrl,
    DateTime? createdAt,
    String? directManagerId,
    String? directManagerName,
    bool? hasDirectManager,
    String? rejectionReason,
    List<dynamic>? timeline,
    String? managerId,
    String? managerName,
    DateTime? managerActionAt,
    String? managerRejectionReason,
    String? hrId,
    String? hrName,
    DateTime? hrActionAt,
    String? hrRejectionReason,
    String? secondManagerId,
    String? secondManagerName,
    DateTime? secondManagerActionAt,
    bool? awaitingSecondManager,
    String? holdingUntil,
    bool? isHoldingActive,
    int? holdingRemainingMinutes,
    String? adminObjectionNote,
    String? adminObjectionBy,
    String? adminObjectionAt,
    bool? adminsObserverOnly,
    String? leaveWorkflow,
  });
}

/// @nodoc
class _$LeaveRequestModelCopyWithImpl<$Res, $Val extends LeaveRequestModel>
    implements $LeaveRequestModelCopyWith<$Res> {
  _$LeaveRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaveTypeId = null,
    Object? leaveTypeName = freezed,
    Object? employeeId = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalDays = null,
    Object? status = null,
    Object? reason = freezed,
    Object? attachmentUrl = freezed,
    Object? createdAt = freezed,
    Object? directManagerId = freezed,
    Object? directManagerName = freezed,
    Object? hasDirectManager = freezed,
    Object? rejectionReason = freezed,
    Object? timeline = freezed,
    Object? managerId = freezed,
    Object? managerName = freezed,
    Object? managerActionAt = freezed,
    Object? managerRejectionReason = freezed,
    Object? hrId = freezed,
    Object? hrName = freezed,
    Object? hrActionAt = freezed,
    Object? hrRejectionReason = freezed,
    Object? secondManagerId = freezed,
    Object? secondManagerName = freezed,
    Object? secondManagerActionAt = freezed,
    Object? awaitingSecondManager = freezed,
    Object? holdingUntil = freezed,
    Object? isHoldingActive = freezed,
    Object? holdingRemainingMinutes = freezed,
    Object? adminObjectionNote = freezed,
    Object? adminObjectionBy = freezed,
    Object? adminObjectionAt = freezed,
    Object? adminsObserverOnly = freezed,
    Object? leaveWorkflow = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            leaveTypeId: null == leaveTypeId
                ? _value.leaveTypeId
                : leaveTypeId // ignore: cast_nullable_to_non_nullable
                      as String,
            leaveTypeName: freezed == leaveTypeName
                ? _value.leaveTypeName
                : leaveTypeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            employeeId: null == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            totalDays: null == totalDays
                ? _value.totalDays
                : totalDays // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            attachmentUrl: freezed == attachmentUrl
                ? _value.attachmentUrl
                : attachmentUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            directManagerId: freezed == directManagerId
                ? _value.directManagerId
                : directManagerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            directManagerName: freezed == directManagerName
                ? _value.directManagerName
                : directManagerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            hasDirectManager: freezed == hasDirectManager
                ? _value.hasDirectManager
                : hasDirectManager // ignore: cast_nullable_to_non_nullable
                      as bool?,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeline: freezed == timeline
                ? _value.timeline
                : timeline // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>?,
            managerId: freezed == managerId
                ? _value.managerId
                : managerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            managerName: freezed == managerName
                ? _value.managerName
                : managerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            managerActionAt: freezed == managerActionAt
                ? _value.managerActionAt
                : managerActionAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            managerRejectionReason: freezed == managerRejectionReason
                ? _value.managerRejectionReason
                : managerRejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            hrId: freezed == hrId
                ? _value.hrId
                : hrId // ignore: cast_nullable_to_non_nullable
                      as String?,
            hrName: freezed == hrName
                ? _value.hrName
                : hrName // ignore: cast_nullable_to_non_nullable
                      as String?,
            hrActionAt: freezed == hrActionAt
                ? _value.hrActionAt
                : hrActionAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            hrRejectionReason: freezed == hrRejectionReason
                ? _value.hrRejectionReason
                : hrRejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            secondManagerId: freezed == secondManagerId
                ? _value.secondManagerId
                : secondManagerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            secondManagerName: freezed == secondManagerName
                ? _value.secondManagerName
                : secondManagerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            secondManagerActionAt: freezed == secondManagerActionAt
                ? _value.secondManagerActionAt
                : secondManagerActionAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            awaitingSecondManager: freezed == awaitingSecondManager
                ? _value.awaitingSecondManager
                : awaitingSecondManager // ignore: cast_nullable_to_non_nullable
                      as bool?,
            holdingUntil: freezed == holdingUntil
                ? _value.holdingUntil
                : holdingUntil // ignore: cast_nullable_to_non_nullable
                      as String?,
            isHoldingActive: freezed == isHoldingActive
                ? _value.isHoldingActive
                : isHoldingActive // ignore: cast_nullable_to_non_nullable
                      as bool?,
            holdingRemainingMinutes: freezed == holdingRemainingMinutes
                ? _value.holdingRemainingMinutes
                : holdingRemainingMinutes // ignore: cast_nullable_to_non_nullable
                      as int?,
            adminObjectionNote: freezed == adminObjectionNote
                ? _value.adminObjectionNote
                : adminObjectionNote // ignore: cast_nullable_to_non_nullable
                      as String?,
            adminObjectionBy: freezed == adminObjectionBy
                ? _value.adminObjectionBy
                : adminObjectionBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            adminObjectionAt: freezed == adminObjectionAt
                ? _value.adminObjectionAt
                : adminObjectionAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            adminsObserverOnly: freezed == adminsObserverOnly
                ? _value.adminsObserverOnly
                : adminsObserverOnly // ignore: cast_nullable_to_non_nullable
                      as bool?,
            leaveWorkflow: freezed == leaveWorkflow
                ? _value.leaveWorkflow
                : leaveWorkflow // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LeaveRequestModelImplCopyWith<$Res>
    implements $LeaveRequestModelCopyWith<$Res> {
  factory _$$LeaveRequestModelImplCopyWith(
    _$LeaveRequestModelImpl value,
    $Res Function(_$LeaveRequestModelImpl) then,
  ) = __$$LeaveRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String leaveTypeId,
    String? leaveTypeName,
    String employeeId,
    DateTime startDate,
    DateTime endDate,
    int totalDays,
    String status,
    String? reason,
    String? attachmentUrl,
    DateTime? createdAt,
    String? directManagerId,
    String? directManagerName,
    bool? hasDirectManager,
    String? rejectionReason,
    List<dynamic>? timeline,
    String? managerId,
    String? managerName,
    DateTime? managerActionAt,
    String? managerRejectionReason,
    String? hrId,
    String? hrName,
    DateTime? hrActionAt,
    String? hrRejectionReason,
    String? secondManagerId,
    String? secondManagerName,
    DateTime? secondManagerActionAt,
    bool? awaitingSecondManager,
    String? holdingUntil,
    bool? isHoldingActive,
    int? holdingRemainingMinutes,
    String? adminObjectionNote,
    String? adminObjectionBy,
    String? adminObjectionAt,
    bool? adminsObserverOnly,
    String? leaveWorkflow,
  });
}

/// @nodoc
class __$$LeaveRequestModelImplCopyWithImpl<$Res>
    extends _$LeaveRequestModelCopyWithImpl<$Res, _$LeaveRequestModelImpl>
    implements _$$LeaveRequestModelImplCopyWith<$Res> {
  __$$LeaveRequestModelImplCopyWithImpl(
    _$LeaveRequestModelImpl _value,
    $Res Function(_$LeaveRequestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaveTypeId = null,
    Object? leaveTypeName = freezed,
    Object? employeeId = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalDays = null,
    Object? status = null,
    Object? reason = freezed,
    Object? attachmentUrl = freezed,
    Object? createdAt = freezed,
    Object? directManagerId = freezed,
    Object? directManagerName = freezed,
    Object? hasDirectManager = freezed,
    Object? rejectionReason = freezed,
    Object? timeline = freezed,
    Object? managerId = freezed,
    Object? managerName = freezed,
    Object? managerActionAt = freezed,
    Object? managerRejectionReason = freezed,
    Object? hrId = freezed,
    Object? hrName = freezed,
    Object? hrActionAt = freezed,
    Object? hrRejectionReason = freezed,
    Object? secondManagerId = freezed,
    Object? secondManagerName = freezed,
    Object? secondManagerActionAt = freezed,
    Object? awaitingSecondManager = freezed,
    Object? holdingUntil = freezed,
    Object? isHoldingActive = freezed,
    Object? holdingRemainingMinutes = freezed,
    Object? adminObjectionNote = freezed,
    Object? adminObjectionBy = freezed,
    Object? adminObjectionAt = freezed,
    Object? adminsObserverOnly = freezed,
    Object? leaveWorkflow = freezed,
  }) {
    return _then(
      _$LeaveRequestModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        leaveTypeId: null == leaveTypeId
            ? _value.leaveTypeId
            : leaveTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        leaveTypeName: freezed == leaveTypeName
            ? _value.leaveTypeName
            : leaveTypeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: null == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        totalDays: null == totalDays
            ? _value.totalDays
            : totalDays // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentUrl: freezed == attachmentUrl
            ? _value.attachmentUrl
            : attachmentUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        directManagerId: freezed == directManagerId
            ? _value.directManagerId
            : directManagerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        directManagerName: freezed == directManagerName
            ? _value.directManagerName
            : directManagerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        hasDirectManager: freezed == hasDirectManager
            ? _value.hasDirectManager
            : hasDirectManager // ignore: cast_nullable_to_non_nullable
                  as bool?,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeline: freezed == timeline
            ? _value._timeline
            : timeline // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
        managerId: freezed == managerId
            ? _value.managerId
            : managerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        managerName: freezed == managerName
            ? _value.managerName
            : managerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        managerActionAt: freezed == managerActionAt
            ? _value.managerActionAt
            : managerActionAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        managerRejectionReason: freezed == managerRejectionReason
            ? _value.managerRejectionReason
            : managerRejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        hrId: freezed == hrId
            ? _value.hrId
            : hrId // ignore: cast_nullable_to_non_nullable
                  as String?,
        hrName: freezed == hrName
            ? _value.hrName
            : hrName // ignore: cast_nullable_to_non_nullable
                  as String?,
        hrActionAt: freezed == hrActionAt
            ? _value.hrActionAt
            : hrActionAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        hrRejectionReason: freezed == hrRejectionReason
            ? _value.hrRejectionReason
            : hrRejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        secondManagerId: freezed == secondManagerId
            ? _value.secondManagerId
            : secondManagerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        secondManagerName: freezed == secondManagerName
            ? _value.secondManagerName
            : secondManagerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        secondManagerActionAt: freezed == secondManagerActionAt
            ? _value.secondManagerActionAt
            : secondManagerActionAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        awaitingSecondManager: freezed == awaitingSecondManager
            ? _value.awaitingSecondManager
            : awaitingSecondManager // ignore: cast_nullable_to_non_nullable
                  as bool?,
        holdingUntil: freezed == holdingUntil
            ? _value.holdingUntil
            : holdingUntil // ignore: cast_nullable_to_non_nullable
                  as String?,
        isHoldingActive: freezed == isHoldingActive
            ? _value.isHoldingActive
            : isHoldingActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
        holdingRemainingMinutes: freezed == holdingRemainingMinutes
            ? _value.holdingRemainingMinutes
            : holdingRemainingMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        adminObjectionNote: freezed == adminObjectionNote
            ? _value.adminObjectionNote
            : adminObjectionNote // ignore: cast_nullable_to_non_nullable
                  as String?,
        adminObjectionBy: freezed == adminObjectionBy
            ? _value.adminObjectionBy
            : adminObjectionBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        adminObjectionAt: freezed == adminObjectionAt
            ? _value.adminObjectionAt
            : adminObjectionAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        adminsObserverOnly: freezed == adminsObserverOnly
            ? _value.adminsObserverOnly
            : adminsObserverOnly // ignore: cast_nullable_to_non_nullable
                  as bool?,
        leaveWorkflow: freezed == leaveWorkflow
            ? _value.leaveWorkflow
            : leaveWorkflow // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LeaveRequestModelImpl implements _LeaveRequestModel {
  const _$LeaveRequestModelImpl({
    required this.id,
    required this.leaveTypeId,
    this.leaveTypeName,
    required this.employeeId,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.status,
    this.reason,
    this.attachmentUrl,
    this.createdAt,
    this.directManagerId,
    this.directManagerName,
    this.hasDirectManager,
    this.rejectionReason,
    final List<dynamic>? timeline,
    this.managerId,
    this.managerName,
    this.managerActionAt,
    this.managerRejectionReason,
    this.hrId,
    this.hrName,
    this.hrActionAt,
    this.hrRejectionReason,
    this.secondManagerId,
    this.secondManagerName,
    this.secondManagerActionAt,
    this.awaitingSecondManager,
    this.holdingUntil,
    this.isHoldingActive,
    this.holdingRemainingMinutes,
    this.adminObjectionNote,
    this.adminObjectionBy,
    this.adminObjectionAt,
    this.adminsObserverOnly,
    this.leaveWorkflow,
  }) : _timeline = timeline;

  factory _$LeaveRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaveRequestModelImplFromJson(json);

  @override
  final String id;
  @override
  final String leaveTypeId;
  @override
  final String? leaveTypeName;
  @override
  final String employeeId;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final int totalDays;
  @override
  final String status;
  @override
  final String? reason;
  @override
  final String? attachmentUrl;
  @override
  final DateTime? createdAt;
  @override
  final String? directManagerId;
  @override
  final String? directManagerName;
  @override
  final bool? hasDirectManager;
  @override
  final String? rejectionReason;
  final List<dynamic>? _timeline;
  @override
  List<dynamic>? get timeline {
    final value = _timeline;
    if (value == null) return null;
    if (_timeline is EqualUnmodifiableListView) return _timeline;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? managerId;
  @override
  final String? managerName;
  @override
  final DateTime? managerActionAt;
  @override
  final String? managerRejectionReason;
  @override
  final String? hrId;
  @override
  final String? hrName;
  @override
  final DateTime? hrActionAt;
  @override
  final String? hrRejectionReason;
  @override
  final String? secondManagerId;
  @override
  final String? secondManagerName;
  @override
  final DateTime? secondManagerActionAt;
  @override
  final bool? awaitingSecondManager;
  @override
  final String? holdingUntil;
  @override
  final bool? isHoldingActive;
  @override
  final int? holdingRemainingMinutes;
  @override
  final String? adminObjectionNote;
  @override
  final String? adminObjectionBy;
  @override
  final String? adminObjectionAt;
  @override
  final bool? adminsObserverOnly;
  @override
  final String? leaveWorkflow;

  @override
  String toString() {
    return 'LeaveRequestModel(id: $id, leaveTypeId: $leaveTypeId, leaveTypeName: $leaveTypeName, employeeId: $employeeId, startDate: $startDate, endDate: $endDate, totalDays: $totalDays, status: $status, reason: $reason, attachmentUrl: $attachmentUrl, createdAt: $createdAt, directManagerId: $directManagerId, directManagerName: $directManagerName, hasDirectManager: $hasDirectManager, rejectionReason: $rejectionReason, timeline: $timeline, managerId: $managerId, managerName: $managerName, managerActionAt: $managerActionAt, managerRejectionReason: $managerRejectionReason, hrId: $hrId, hrName: $hrName, hrActionAt: $hrActionAt, hrRejectionReason: $hrRejectionReason, secondManagerId: $secondManagerId, secondManagerName: $secondManagerName, secondManagerActionAt: $secondManagerActionAt, awaitingSecondManager: $awaitingSecondManager, holdingUntil: $holdingUntil, isHoldingActive: $isHoldingActive, holdingRemainingMinutes: $holdingRemainingMinutes, adminObjectionNote: $adminObjectionNote, adminObjectionBy: $adminObjectionBy, adminObjectionAt: $adminObjectionAt, adminsObserverOnly: $adminsObserverOnly, leaveWorkflow: $leaveWorkflow)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaveRequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.leaveTypeId, leaveTypeId) ||
                other.leaveTypeId == leaveTypeId) &&
            (identical(other.leaveTypeName, leaveTypeName) ||
                other.leaveTypeName == leaveTypeName) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDays, totalDays) ||
                other.totalDays == totalDays) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.attachmentUrl, attachmentUrl) ||
                other.attachmentUrl == attachmentUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.directManagerId, directManagerId) ||
                other.directManagerId == directManagerId) &&
            (identical(other.directManagerName, directManagerName) ||
                other.directManagerName == directManagerName) &&
            (identical(other.hasDirectManager, hasDirectManager) ||
                other.hasDirectManager == hasDirectManager) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            const DeepCollectionEquality().equals(other._timeline, _timeline) &&
            (identical(other.managerId, managerId) ||
                other.managerId == managerId) &&
            (identical(other.managerName, managerName) ||
                other.managerName == managerName) &&
            (identical(other.managerActionAt, managerActionAt) ||
                other.managerActionAt == managerActionAt) &&
            (identical(other.managerRejectionReason, managerRejectionReason) ||
                other.managerRejectionReason == managerRejectionReason) &&
            (identical(other.hrId, hrId) || other.hrId == hrId) &&
            (identical(other.hrName, hrName) || other.hrName == hrName) &&
            (identical(other.hrActionAt, hrActionAt) ||
                other.hrActionAt == hrActionAt) &&
            (identical(other.hrRejectionReason, hrRejectionReason) ||
                other.hrRejectionReason == hrRejectionReason) &&
            (identical(other.secondManagerId, secondManagerId) ||
                other.secondManagerId == secondManagerId) &&
            (identical(other.secondManagerName, secondManagerName) ||
                other.secondManagerName == secondManagerName) &&
            (identical(other.secondManagerActionAt, secondManagerActionAt) ||
                other.secondManagerActionAt == secondManagerActionAt) &&
            (identical(other.awaitingSecondManager, awaitingSecondManager) ||
                other.awaitingSecondManager == awaitingSecondManager) &&
            (identical(other.holdingUntil, holdingUntil) ||
                other.holdingUntil == holdingUntil) &&
            (identical(other.isHoldingActive, isHoldingActive) ||
                other.isHoldingActive == isHoldingActive) &&
            (identical(
                  other.holdingRemainingMinutes,
                  holdingRemainingMinutes,
                ) ||
                other.holdingRemainingMinutes == holdingRemainingMinutes) &&
            (identical(other.adminObjectionNote, adminObjectionNote) ||
                other.adminObjectionNote == adminObjectionNote) &&
            (identical(other.adminObjectionBy, adminObjectionBy) ||
                other.adminObjectionBy == adminObjectionBy) &&
            (identical(other.adminObjectionAt, adminObjectionAt) ||
                other.adminObjectionAt == adminObjectionAt) &&
            (identical(other.adminsObserverOnly, adminsObserverOnly) ||
                other.adminsObserverOnly == adminsObserverOnly) &&
            (identical(other.leaveWorkflow, leaveWorkflow) ||
                other.leaveWorkflow == leaveWorkflow));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    leaveTypeId,
    leaveTypeName,
    employeeId,
    startDate,
    endDate,
    totalDays,
    status,
    reason,
    attachmentUrl,
    createdAt,
    directManagerId,
    directManagerName,
    hasDirectManager,
    rejectionReason,
    const DeepCollectionEquality().hash(_timeline),
    managerId,
    managerName,
    managerActionAt,
    managerRejectionReason,
    hrId,
    hrName,
    hrActionAt,
    hrRejectionReason,
    secondManagerId,
    secondManagerName,
    secondManagerActionAt,
    awaitingSecondManager,
    holdingUntil,
    isHoldingActive,
    holdingRemainingMinutes,
    adminObjectionNote,
    adminObjectionBy,
    adminObjectionAt,
    adminsObserverOnly,
    leaveWorkflow,
  ]);

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaveRequestModelImplCopyWith<_$LeaveRequestModelImpl> get copyWith =>
      __$$LeaveRequestModelImplCopyWithImpl<_$LeaveRequestModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaveRequestModelImplToJson(this);
  }
}

abstract class _LeaveRequestModel implements LeaveRequestModel {
  const factory _LeaveRequestModel({
    required final String id,
    required final String leaveTypeId,
    final String? leaveTypeName,
    required final String employeeId,
    required final DateTime startDate,
    required final DateTime endDate,
    required final int totalDays,
    required final String status,
    final String? reason,
    final String? attachmentUrl,
    final DateTime? createdAt,
    final String? directManagerId,
    final String? directManagerName,
    final bool? hasDirectManager,
    final String? rejectionReason,
    final List<dynamic>? timeline,
    final String? managerId,
    final String? managerName,
    final DateTime? managerActionAt,
    final String? managerRejectionReason,
    final String? hrId,
    final String? hrName,
    final DateTime? hrActionAt,
    final String? hrRejectionReason,
    final String? secondManagerId,
    final String? secondManagerName,
    final DateTime? secondManagerActionAt,
    final bool? awaitingSecondManager,
    final String? holdingUntil,
    final bool? isHoldingActive,
    final int? holdingRemainingMinutes,
    final String? adminObjectionNote,
    final String? adminObjectionBy,
    final String? adminObjectionAt,
    final bool? adminsObserverOnly,
    final String? leaveWorkflow,
  }) = _$LeaveRequestModelImpl;

  factory _LeaveRequestModel.fromJson(Map<String, dynamic> json) =
      _$LeaveRequestModelImpl.fromJson;

  @override
  String get id;
  @override
  String get leaveTypeId;
  @override
  String? get leaveTypeName;
  @override
  String get employeeId;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  int get totalDays;
  @override
  String get status;
  @override
  String? get reason;
  @override
  String? get attachmentUrl;
  @override
  DateTime? get createdAt;
  @override
  String? get directManagerId;
  @override
  String? get directManagerName;
  @override
  bool? get hasDirectManager;
  @override
  String? get rejectionReason;
  @override
  List<dynamic>? get timeline;
  @override
  String? get managerId;
  @override
  String? get managerName;
  @override
  DateTime? get managerActionAt;
  @override
  String? get managerRejectionReason;
  @override
  String? get hrId;
  @override
  String? get hrName;
  @override
  DateTime? get hrActionAt;
  @override
  String? get hrRejectionReason;
  @override
  String? get secondManagerId;
  @override
  String? get secondManagerName;
  @override
  DateTime? get secondManagerActionAt;
  @override
  bool? get awaitingSecondManager;
  @override
  String? get holdingUntil;
  @override
  bool? get isHoldingActive;
  @override
  int? get holdingRemainingMinutes;
  @override
  String? get adminObjectionNote;
  @override
  String? get adminObjectionBy;
  @override
  String? get adminObjectionAt;
  @override
  bool? get adminsObserverOnly;
  @override
  String? get leaveWorkflow;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaveRequestModelImplCopyWith<_$LeaveRequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
