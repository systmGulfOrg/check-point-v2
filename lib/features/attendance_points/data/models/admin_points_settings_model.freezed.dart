// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_points_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminPointsSettingsModel _$AdminPointsSettingsModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminPointsSettingsModel.fromJson(json);
}

/// @nodoc
mixin _$AdminPointsSettingsModel {
  int get graceMinutes => throw _privateConstructorUsedError;
  int get greenStep => throw _privateConstructorUsedError;
  int get redStep => throw _privateConstructorUsedError;
  int get dailyGreenCap => throw _privateConstructorUsedError;
  int get greenExpiryDays => throw _privateConstructorUsedError;
  int get redExchangeRate => throw _privateConstructorUsedError;
  int get blackExchangeCost => throw _privateConstructorUsedError;
  bool get tieredRateEnabled => throw _privateConstructorUsedError;
  int get tieredThreshold => throw _privateConstructorUsedError;
  int get tieredRateAfter => throw _privateConstructorUsedError;
  bool get gpsRequiredForEarly => throw _privateConstructorUsedError;
  bool get leaderboardIndividualEnabled => throw _privateConstructorUsedError;
  int get bronzeThreshold => throw _privateConstructorUsedError;
  int get silverThreshold => throw _privateConstructorUsedError;
  int get goldThreshold => throw _privateConstructorUsedError;
  int get diamondThreshold => throw _privateConstructorUsedError;
  bool get pointsEnabled => throw _privateConstructorUsedError;
  int get earlyMinMinutes => throw _privateConstructorUsedError;
  bool get autoAbsenceEnabled => throw _privateConstructorUsedError;
  int get autoAbsencePoints => throw _privateConstructorUsedError;
  bool get exemptAdminsFromAutoAbsence => throw _privateConstructorUsedError;

  /// Serializes this AdminPointsSettingsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminPointsSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminPointsSettingsModelCopyWith<AdminPointsSettingsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminPointsSettingsModelCopyWith<$Res> {
  factory $AdminPointsSettingsModelCopyWith(
    AdminPointsSettingsModel value,
    $Res Function(AdminPointsSettingsModel) then,
  ) = _$AdminPointsSettingsModelCopyWithImpl<$Res, AdminPointsSettingsModel>;
  @useResult
  $Res call({
    int graceMinutes,
    int greenStep,
    int redStep,
    int dailyGreenCap,
    int greenExpiryDays,
    int redExchangeRate,
    int blackExchangeCost,
    bool tieredRateEnabled,
    int tieredThreshold,
    int tieredRateAfter,
    bool gpsRequiredForEarly,
    bool leaderboardIndividualEnabled,
    int bronzeThreshold,
    int silverThreshold,
    int goldThreshold,
    int diamondThreshold,
    bool pointsEnabled,
    int earlyMinMinutes,
    bool autoAbsenceEnabled,
    int autoAbsencePoints,
    bool exemptAdminsFromAutoAbsence,
  });
}

/// @nodoc
class _$AdminPointsSettingsModelCopyWithImpl<
  $Res,
  $Val extends AdminPointsSettingsModel
>
    implements $AdminPointsSettingsModelCopyWith<$Res> {
  _$AdminPointsSettingsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminPointsSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? graceMinutes = null,
    Object? greenStep = null,
    Object? redStep = null,
    Object? dailyGreenCap = null,
    Object? greenExpiryDays = null,
    Object? redExchangeRate = null,
    Object? blackExchangeCost = null,
    Object? tieredRateEnabled = null,
    Object? tieredThreshold = null,
    Object? tieredRateAfter = null,
    Object? gpsRequiredForEarly = null,
    Object? leaderboardIndividualEnabled = null,
    Object? bronzeThreshold = null,
    Object? silverThreshold = null,
    Object? goldThreshold = null,
    Object? diamondThreshold = null,
    Object? pointsEnabled = null,
    Object? earlyMinMinutes = null,
    Object? autoAbsenceEnabled = null,
    Object? autoAbsencePoints = null,
    Object? exemptAdminsFromAutoAbsence = null,
  }) {
    return _then(
      _value.copyWith(
            graceMinutes: null == graceMinutes
                ? _value.graceMinutes
                : graceMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            greenStep: null == greenStep
                ? _value.greenStep
                : greenStep // ignore: cast_nullable_to_non_nullable
                      as int,
            redStep: null == redStep
                ? _value.redStep
                : redStep // ignore: cast_nullable_to_non_nullable
                      as int,
            dailyGreenCap: null == dailyGreenCap
                ? _value.dailyGreenCap
                : dailyGreenCap // ignore: cast_nullable_to_non_nullable
                      as int,
            greenExpiryDays: null == greenExpiryDays
                ? _value.greenExpiryDays
                : greenExpiryDays // ignore: cast_nullable_to_non_nullable
                      as int,
            redExchangeRate: null == redExchangeRate
                ? _value.redExchangeRate
                : redExchangeRate // ignore: cast_nullable_to_non_nullable
                      as int,
            blackExchangeCost: null == blackExchangeCost
                ? _value.blackExchangeCost
                : blackExchangeCost // ignore: cast_nullable_to_non_nullable
                      as int,
            tieredRateEnabled: null == tieredRateEnabled
                ? _value.tieredRateEnabled
                : tieredRateEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            tieredThreshold: null == tieredThreshold
                ? _value.tieredThreshold
                : tieredThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            tieredRateAfter: null == tieredRateAfter
                ? _value.tieredRateAfter
                : tieredRateAfter // ignore: cast_nullable_to_non_nullable
                      as int,
            gpsRequiredForEarly: null == gpsRequiredForEarly
                ? _value.gpsRequiredForEarly
                : gpsRequiredForEarly // ignore: cast_nullable_to_non_nullable
                      as bool,
            leaderboardIndividualEnabled: null == leaderboardIndividualEnabled
                ? _value.leaderboardIndividualEnabled
                : leaderboardIndividualEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            bronzeThreshold: null == bronzeThreshold
                ? _value.bronzeThreshold
                : bronzeThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            silverThreshold: null == silverThreshold
                ? _value.silverThreshold
                : silverThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            goldThreshold: null == goldThreshold
                ? _value.goldThreshold
                : goldThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            diamondThreshold: null == diamondThreshold
                ? _value.diamondThreshold
                : diamondThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            pointsEnabled: null == pointsEnabled
                ? _value.pointsEnabled
                : pointsEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            earlyMinMinutes: null == earlyMinMinutes
                ? _value.earlyMinMinutes
                : earlyMinMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            autoAbsenceEnabled: null == autoAbsenceEnabled
                ? _value.autoAbsenceEnabled
                : autoAbsenceEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoAbsencePoints: null == autoAbsencePoints
                ? _value.autoAbsencePoints
                : autoAbsencePoints // ignore: cast_nullable_to_non_nullable
                      as int,
            exemptAdminsFromAutoAbsence: null == exemptAdminsFromAutoAbsence
                ? _value.exemptAdminsFromAutoAbsence
                : exemptAdminsFromAutoAbsence // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminPointsSettingsModelImplCopyWith<$Res>
    implements $AdminPointsSettingsModelCopyWith<$Res> {
  factory _$$AdminPointsSettingsModelImplCopyWith(
    _$AdminPointsSettingsModelImpl value,
    $Res Function(_$AdminPointsSettingsModelImpl) then,
  ) = __$$AdminPointsSettingsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int graceMinutes,
    int greenStep,
    int redStep,
    int dailyGreenCap,
    int greenExpiryDays,
    int redExchangeRate,
    int blackExchangeCost,
    bool tieredRateEnabled,
    int tieredThreshold,
    int tieredRateAfter,
    bool gpsRequiredForEarly,
    bool leaderboardIndividualEnabled,
    int bronzeThreshold,
    int silverThreshold,
    int goldThreshold,
    int diamondThreshold,
    bool pointsEnabled,
    int earlyMinMinutes,
    bool autoAbsenceEnabled,
    int autoAbsencePoints,
    bool exemptAdminsFromAutoAbsence,
  });
}

/// @nodoc
class __$$AdminPointsSettingsModelImplCopyWithImpl<$Res>
    extends
        _$AdminPointsSettingsModelCopyWithImpl<
          $Res,
          _$AdminPointsSettingsModelImpl
        >
    implements _$$AdminPointsSettingsModelImplCopyWith<$Res> {
  __$$AdminPointsSettingsModelImplCopyWithImpl(
    _$AdminPointsSettingsModelImpl _value,
    $Res Function(_$AdminPointsSettingsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminPointsSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? graceMinutes = null,
    Object? greenStep = null,
    Object? redStep = null,
    Object? dailyGreenCap = null,
    Object? greenExpiryDays = null,
    Object? redExchangeRate = null,
    Object? blackExchangeCost = null,
    Object? tieredRateEnabled = null,
    Object? tieredThreshold = null,
    Object? tieredRateAfter = null,
    Object? gpsRequiredForEarly = null,
    Object? leaderboardIndividualEnabled = null,
    Object? bronzeThreshold = null,
    Object? silverThreshold = null,
    Object? goldThreshold = null,
    Object? diamondThreshold = null,
    Object? pointsEnabled = null,
    Object? earlyMinMinutes = null,
    Object? autoAbsenceEnabled = null,
    Object? autoAbsencePoints = null,
    Object? exemptAdminsFromAutoAbsence = null,
  }) {
    return _then(
      _$AdminPointsSettingsModelImpl(
        graceMinutes: null == graceMinutes
            ? _value.graceMinutes
            : graceMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        greenStep: null == greenStep
            ? _value.greenStep
            : greenStep // ignore: cast_nullable_to_non_nullable
                  as int,
        redStep: null == redStep
            ? _value.redStep
            : redStep // ignore: cast_nullable_to_non_nullable
                  as int,
        dailyGreenCap: null == dailyGreenCap
            ? _value.dailyGreenCap
            : dailyGreenCap // ignore: cast_nullable_to_non_nullable
                  as int,
        greenExpiryDays: null == greenExpiryDays
            ? _value.greenExpiryDays
            : greenExpiryDays // ignore: cast_nullable_to_non_nullable
                  as int,
        redExchangeRate: null == redExchangeRate
            ? _value.redExchangeRate
            : redExchangeRate // ignore: cast_nullable_to_non_nullable
                  as int,
        blackExchangeCost: null == blackExchangeCost
            ? _value.blackExchangeCost
            : blackExchangeCost // ignore: cast_nullable_to_non_nullable
                  as int,
        tieredRateEnabled: null == tieredRateEnabled
            ? _value.tieredRateEnabled
            : tieredRateEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        tieredThreshold: null == tieredThreshold
            ? _value.tieredThreshold
            : tieredThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        tieredRateAfter: null == tieredRateAfter
            ? _value.tieredRateAfter
            : tieredRateAfter // ignore: cast_nullable_to_non_nullable
                  as int,
        gpsRequiredForEarly: null == gpsRequiredForEarly
            ? _value.gpsRequiredForEarly
            : gpsRequiredForEarly // ignore: cast_nullable_to_non_nullable
                  as bool,
        leaderboardIndividualEnabled: null == leaderboardIndividualEnabled
            ? _value.leaderboardIndividualEnabled
            : leaderboardIndividualEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        bronzeThreshold: null == bronzeThreshold
            ? _value.bronzeThreshold
            : bronzeThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        silverThreshold: null == silverThreshold
            ? _value.silverThreshold
            : silverThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        goldThreshold: null == goldThreshold
            ? _value.goldThreshold
            : goldThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        diamondThreshold: null == diamondThreshold
            ? _value.diamondThreshold
            : diamondThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        pointsEnabled: null == pointsEnabled
            ? _value.pointsEnabled
            : pointsEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        earlyMinMinutes: null == earlyMinMinutes
            ? _value.earlyMinMinutes
            : earlyMinMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        autoAbsenceEnabled: null == autoAbsenceEnabled
            ? _value.autoAbsenceEnabled
            : autoAbsenceEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoAbsencePoints: null == autoAbsencePoints
            ? _value.autoAbsencePoints
            : autoAbsencePoints // ignore: cast_nullable_to_non_nullable
                  as int,
        exemptAdminsFromAutoAbsence: null == exemptAdminsFromAutoAbsence
            ? _value.exemptAdminsFromAutoAbsence
            : exemptAdminsFromAutoAbsence // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminPointsSettingsModelImpl implements _AdminPointsSettingsModel {
  const _$AdminPointsSettingsModelImpl({
    this.graceMinutes = 10,
    this.greenStep = 10,
    this.redStep = 15,
    this.dailyGreenCap = 10,
    this.greenExpiryDays = 90,
    this.redExchangeRate = 1,
    this.blackExchangeCost = 30,
    this.tieredRateEnabled = false,
    this.tieredThreshold = 5,
    this.tieredRateAfter = 3,
    this.gpsRequiredForEarly = true,
    this.leaderboardIndividualEnabled = true,
    this.bronzeThreshold = 0,
    this.silverThreshold = 101,
    this.goldThreshold = 251,
    this.diamondThreshold = 501,
    this.pointsEnabled = true,
    this.earlyMinMinutes = 10,
    this.autoAbsenceEnabled = true,
    this.autoAbsencePoints = 1,
    this.exemptAdminsFromAutoAbsence = true,
  });

  factory _$AdminPointsSettingsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminPointsSettingsModelImplFromJson(json);

  @override
  @JsonKey()
  final int graceMinutes;
  @override
  @JsonKey()
  final int greenStep;
  @override
  @JsonKey()
  final int redStep;
  @override
  @JsonKey()
  final int dailyGreenCap;
  @override
  @JsonKey()
  final int greenExpiryDays;
  @override
  @JsonKey()
  final int redExchangeRate;
  @override
  @JsonKey()
  final int blackExchangeCost;
  @override
  @JsonKey()
  final bool tieredRateEnabled;
  @override
  @JsonKey()
  final int tieredThreshold;
  @override
  @JsonKey()
  final int tieredRateAfter;
  @override
  @JsonKey()
  final bool gpsRequiredForEarly;
  @override
  @JsonKey()
  final bool leaderboardIndividualEnabled;
  @override
  @JsonKey()
  final int bronzeThreshold;
  @override
  @JsonKey()
  final int silverThreshold;
  @override
  @JsonKey()
  final int goldThreshold;
  @override
  @JsonKey()
  final int diamondThreshold;
  @override
  @JsonKey()
  final bool pointsEnabled;
  @override
  @JsonKey()
  final int earlyMinMinutes;
  @override
  @JsonKey()
  final bool autoAbsenceEnabled;
  @override
  @JsonKey()
  final int autoAbsencePoints;
  @override
  @JsonKey()
  final bool exemptAdminsFromAutoAbsence;

  @override
  String toString() {
    return 'AdminPointsSettingsModel(graceMinutes: $graceMinutes, greenStep: $greenStep, redStep: $redStep, dailyGreenCap: $dailyGreenCap, greenExpiryDays: $greenExpiryDays, redExchangeRate: $redExchangeRate, blackExchangeCost: $blackExchangeCost, tieredRateEnabled: $tieredRateEnabled, tieredThreshold: $tieredThreshold, tieredRateAfter: $tieredRateAfter, gpsRequiredForEarly: $gpsRequiredForEarly, leaderboardIndividualEnabled: $leaderboardIndividualEnabled, bronzeThreshold: $bronzeThreshold, silverThreshold: $silverThreshold, goldThreshold: $goldThreshold, diamondThreshold: $diamondThreshold, pointsEnabled: $pointsEnabled, earlyMinMinutes: $earlyMinMinutes, autoAbsenceEnabled: $autoAbsenceEnabled, autoAbsencePoints: $autoAbsencePoints, exemptAdminsFromAutoAbsence: $exemptAdminsFromAutoAbsence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminPointsSettingsModelImpl &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.greenStep, greenStep) ||
                other.greenStep == greenStep) &&
            (identical(other.redStep, redStep) || other.redStep == redStep) &&
            (identical(other.dailyGreenCap, dailyGreenCap) ||
                other.dailyGreenCap == dailyGreenCap) &&
            (identical(other.greenExpiryDays, greenExpiryDays) ||
                other.greenExpiryDays == greenExpiryDays) &&
            (identical(other.redExchangeRate, redExchangeRate) ||
                other.redExchangeRate == redExchangeRate) &&
            (identical(other.blackExchangeCost, blackExchangeCost) ||
                other.blackExchangeCost == blackExchangeCost) &&
            (identical(other.tieredRateEnabled, tieredRateEnabled) ||
                other.tieredRateEnabled == tieredRateEnabled) &&
            (identical(other.tieredThreshold, tieredThreshold) ||
                other.tieredThreshold == tieredThreshold) &&
            (identical(other.tieredRateAfter, tieredRateAfter) ||
                other.tieredRateAfter == tieredRateAfter) &&
            (identical(other.gpsRequiredForEarly, gpsRequiredForEarly) ||
                other.gpsRequiredForEarly == gpsRequiredForEarly) &&
            (identical(
                  other.leaderboardIndividualEnabled,
                  leaderboardIndividualEnabled,
                ) ||
                other.leaderboardIndividualEnabled ==
                    leaderboardIndividualEnabled) &&
            (identical(other.bronzeThreshold, bronzeThreshold) ||
                other.bronzeThreshold == bronzeThreshold) &&
            (identical(other.silverThreshold, silverThreshold) ||
                other.silverThreshold == silverThreshold) &&
            (identical(other.goldThreshold, goldThreshold) ||
                other.goldThreshold == goldThreshold) &&
            (identical(other.diamondThreshold, diamondThreshold) ||
                other.diamondThreshold == diamondThreshold) &&
            (identical(other.pointsEnabled, pointsEnabled) ||
                other.pointsEnabled == pointsEnabled) &&
            (identical(other.earlyMinMinutes, earlyMinMinutes) ||
                other.earlyMinMinutes == earlyMinMinutes) &&
            (identical(other.autoAbsenceEnabled, autoAbsenceEnabled) ||
                other.autoAbsenceEnabled == autoAbsenceEnabled) &&
            (identical(other.autoAbsencePoints, autoAbsencePoints) ||
                other.autoAbsencePoints == autoAbsencePoints) &&
            (identical(
                  other.exemptAdminsFromAutoAbsence,
                  exemptAdminsFromAutoAbsence,
                ) ||
                other.exemptAdminsFromAutoAbsence ==
                    exemptAdminsFromAutoAbsence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    graceMinutes,
    greenStep,
    redStep,
    dailyGreenCap,
    greenExpiryDays,
    redExchangeRate,
    blackExchangeCost,
    tieredRateEnabled,
    tieredThreshold,
    tieredRateAfter,
    gpsRequiredForEarly,
    leaderboardIndividualEnabled,
    bronzeThreshold,
    silverThreshold,
    goldThreshold,
    diamondThreshold,
    pointsEnabled,
    earlyMinMinutes,
    autoAbsenceEnabled,
    autoAbsencePoints,
    exemptAdminsFromAutoAbsence,
  ]);

  /// Create a copy of AdminPointsSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminPointsSettingsModelImplCopyWith<_$AdminPointsSettingsModelImpl>
  get copyWith =>
      __$$AdminPointsSettingsModelImplCopyWithImpl<
        _$AdminPointsSettingsModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminPointsSettingsModelImplToJson(this);
  }
}

abstract class _AdminPointsSettingsModel implements AdminPointsSettingsModel {
  const factory _AdminPointsSettingsModel({
    final int graceMinutes,
    final int greenStep,
    final int redStep,
    final int dailyGreenCap,
    final int greenExpiryDays,
    final int redExchangeRate,
    final int blackExchangeCost,
    final bool tieredRateEnabled,
    final int tieredThreshold,
    final int tieredRateAfter,
    final bool gpsRequiredForEarly,
    final bool leaderboardIndividualEnabled,
    final int bronzeThreshold,
    final int silverThreshold,
    final int goldThreshold,
    final int diamondThreshold,
    final bool pointsEnabled,
    final int earlyMinMinutes,
    final bool autoAbsenceEnabled,
    final int autoAbsencePoints,
    final bool exemptAdminsFromAutoAbsence,
  }) = _$AdminPointsSettingsModelImpl;

  factory _AdminPointsSettingsModel.fromJson(Map<String, dynamic> json) =
      _$AdminPointsSettingsModelImpl.fromJson;

  @override
  int get graceMinutes;
  @override
  int get greenStep;
  @override
  int get redStep;
  @override
  int get dailyGreenCap;
  @override
  int get greenExpiryDays;
  @override
  int get redExchangeRate;
  @override
  int get blackExchangeCost;
  @override
  bool get tieredRateEnabled;
  @override
  int get tieredThreshold;
  @override
  int get tieredRateAfter;
  @override
  bool get gpsRequiredForEarly;
  @override
  bool get leaderboardIndividualEnabled;
  @override
  int get bronzeThreshold;
  @override
  int get silverThreshold;
  @override
  int get goldThreshold;
  @override
  int get diamondThreshold;
  @override
  bool get pointsEnabled;
  @override
  int get earlyMinMinutes;
  @override
  bool get autoAbsenceEnabled;
  @override
  int get autoAbsencePoints;
  @override
  bool get exemptAdminsFromAutoAbsence;

  /// Create a copy of AdminPointsSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminPointsSettingsModelImplCopyWith<_$AdminPointsSettingsModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminPointsSettingsResponseModel _$AdminPointsSettingsResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminPointsSettingsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AdminPointsSettingsResponseModel {
  AdminPointsSettingsModel? get value => throw _privateConstructorUsedError;
  bool? get isSuccess => throw _privateConstructorUsedError;
  String? get successMessage => throw _privateConstructorUsedError;
  List<String>? get errors => throw _privateConstructorUsedError;

  /// Serializes this AdminPointsSettingsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminPointsSettingsResponseModelCopyWith<AdminPointsSettingsResponseModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminPointsSettingsResponseModelCopyWith<$Res> {
  factory $AdminPointsSettingsResponseModelCopyWith(
    AdminPointsSettingsResponseModel value,
    $Res Function(AdminPointsSettingsResponseModel) then,
  ) =
      _$AdminPointsSettingsResponseModelCopyWithImpl<
        $Res,
        AdminPointsSettingsResponseModel
      >;
  @useResult
  $Res call({
    AdminPointsSettingsModel? value,
    bool? isSuccess,
    String? successMessage,
    List<String>? errors,
  });

  $AdminPointsSettingsModelCopyWith<$Res>? get value;
}

/// @nodoc
class _$AdminPointsSettingsResponseModelCopyWithImpl<
  $Res,
  $Val extends AdminPointsSettingsResponseModel
>
    implements $AdminPointsSettingsResponseModelCopyWith<$Res> {
  _$AdminPointsSettingsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? isSuccess = freezed,
    Object? successMessage = freezed,
    Object? errors = freezed,
  }) {
    return _then(
      _value.copyWith(
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as AdminPointsSettingsModel?,
            isSuccess: freezed == isSuccess
                ? _value.isSuccess
                : isSuccess // ignore: cast_nullable_to_non_nullable
                      as bool?,
            successMessage: freezed == successMessage
                ? _value.successMessage
                : successMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            errors: freezed == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminPointsSettingsModelCopyWith<$Res>? get value {
    if (_value.value == null) {
      return null;
    }

    return $AdminPointsSettingsModelCopyWith<$Res>(_value.value!, (value) {
      return _then(_value.copyWith(value: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminPointsSettingsResponseModelImplCopyWith<$Res>
    implements $AdminPointsSettingsResponseModelCopyWith<$Res> {
  factory _$$AdminPointsSettingsResponseModelImplCopyWith(
    _$AdminPointsSettingsResponseModelImpl value,
    $Res Function(_$AdminPointsSettingsResponseModelImpl) then,
  ) = __$$AdminPointsSettingsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    AdminPointsSettingsModel? value,
    bool? isSuccess,
    String? successMessage,
    List<String>? errors,
  });

  @override
  $AdminPointsSettingsModelCopyWith<$Res>? get value;
}

/// @nodoc
class __$$AdminPointsSettingsResponseModelImplCopyWithImpl<$Res>
    extends
        _$AdminPointsSettingsResponseModelCopyWithImpl<
          $Res,
          _$AdminPointsSettingsResponseModelImpl
        >
    implements _$$AdminPointsSettingsResponseModelImplCopyWith<$Res> {
  __$$AdminPointsSettingsResponseModelImplCopyWithImpl(
    _$AdminPointsSettingsResponseModelImpl _value,
    $Res Function(_$AdminPointsSettingsResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? isSuccess = freezed,
    Object? successMessage = freezed,
    Object? errors = freezed,
  }) {
    return _then(
      _$AdminPointsSettingsResponseModelImpl(
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as AdminPointsSettingsModel?,
        isSuccess: freezed == isSuccess
            ? _value.isSuccess
            : isSuccess // ignore: cast_nullable_to_non_nullable
                  as bool?,
        successMessage: freezed == successMessage
            ? _value.successMessage
            : successMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        errors: freezed == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminPointsSettingsResponseModelImpl
    implements _AdminPointsSettingsResponseModel {
  const _$AdminPointsSettingsResponseModelImpl({
    this.value,
    this.isSuccess,
    this.successMessage,
    final List<String>? errors,
  }) : _errors = errors;

  factory _$AdminPointsSettingsResponseModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminPointsSettingsResponseModelImplFromJson(json);

  @override
  final AdminPointsSettingsModel? value;
  @override
  final bool? isSuccess;
  @override
  final String? successMessage;
  final List<String>? _errors;
  @override
  List<String>? get errors {
    final value = _errors;
    if (value == null) return null;
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'AdminPointsSettingsResponseModel(value: $value, isSuccess: $isSuccess, successMessage: $successMessage, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminPointsSettingsResponseModelImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    value,
    isSuccess,
    successMessage,
    const DeepCollectionEquality().hash(_errors),
  );

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminPointsSettingsResponseModelImplCopyWith<
    _$AdminPointsSettingsResponseModelImpl
  >
  get copyWith =>
      __$$AdminPointsSettingsResponseModelImplCopyWithImpl<
        _$AdminPointsSettingsResponseModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminPointsSettingsResponseModelImplToJson(this);
  }
}

abstract class _AdminPointsSettingsResponseModel
    implements AdminPointsSettingsResponseModel {
  const factory _AdminPointsSettingsResponseModel({
    final AdminPointsSettingsModel? value,
    final bool? isSuccess,
    final String? successMessage,
    final List<String>? errors,
  }) = _$AdminPointsSettingsResponseModelImpl;

  factory _AdminPointsSettingsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) = _$AdminPointsSettingsResponseModelImpl.fromJson;

  @override
  AdminPointsSettingsModel? get value;
  @override
  bool? get isSuccess;
  @override
  String? get successMessage;
  @override
  List<String>? get errors;

  /// Create a copy of AdminPointsSettingsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminPointsSettingsResponseModelImplCopyWith<
    _$AdminPointsSettingsResponseModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
