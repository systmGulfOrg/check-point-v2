import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_points_settings_model.freezed.dart';
part 'admin_points_settings_model.g.dart';

@freezed
class AdminPointsSettingsModel with _$AdminPointsSettingsModel {
  const factory AdminPointsSettingsModel({
    @Default(10) int graceMinutes,
    @Default(10) int greenStep,
    @Default(15) int redStep,
    @Default(10) int dailyGreenCap,
    @Default(90) int greenExpiryDays,
    @Default(1) int redExchangeRate,
    @Default(30) int blackExchangeCost,
    @Default(false) bool tieredRateEnabled,
    @Default(5) int tieredThreshold,
    @Default(3) int tieredRateAfter,
    @Default(true) bool gpsRequiredForEarly,
    @Default(true) bool leaderboardIndividualEnabled,
    @Default(0) int bronzeThreshold,
    @Default(101) int silverThreshold,
    @Default(251) int goldThreshold,
    @Default(501) int diamondThreshold,
    @Default(true) bool pointsEnabled,
    @Default(10) int earlyMinMinutes,
    @Default(true) bool autoAbsenceEnabled,
    @Default(1) int autoAbsencePoints,
    @Default(true) bool exemptAdminsFromAutoAbsence,
  }) = _AdminPointsSettingsModel;

  factory AdminPointsSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$AdminPointsSettingsModelFromJson(json);
}

@freezed
class AdminPointsSettingsResponseModel with _$AdminPointsSettingsResponseModel {
  const factory AdminPointsSettingsResponseModel({
    AdminPointsSettingsModel? value,
    bool? isSuccess,
    String? successMessage,
    List<String>? errors,
  }) = _AdminPointsSettingsResponseModel;

  factory AdminPointsSettingsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AdminPointsSettingsResponseModelFromJson(json);
}
