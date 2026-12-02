// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_points_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminPointsSettingsModelImpl _$$AdminPointsSettingsModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminPointsSettingsModelImpl(
  graceMinutes: (json['graceMinutes'] as num?)?.toInt() ?? 10,
  greenStep: (json['greenStep'] as num?)?.toInt() ?? 10,
  redStep: (json['redStep'] as num?)?.toInt() ?? 15,
  dailyGreenCap: (json['dailyGreenCap'] as num?)?.toInt() ?? 10,
  greenExpiryDays: (json['greenExpiryDays'] as num?)?.toInt() ?? 90,
  redExchangeRate: (json['redExchangeRate'] as num?)?.toInt() ?? 1,
  blackExchangeCost: (json['blackExchangeCost'] as num?)?.toInt() ?? 30,
  tieredRateEnabled: json['tieredRateEnabled'] as bool? ?? false,
  tieredThreshold: (json['tieredThreshold'] as num?)?.toInt() ?? 5,
  tieredRateAfter: (json['tieredRateAfter'] as num?)?.toInt() ?? 3,
  gpsRequiredForEarly: json['gpsRequiredForEarly'] as bool? ?? true,
  leaderboardIndividualEnabled:
      json['leaderboardIndividualEnabled'] as bool? ?? true,
  bronzeThreshold: (json['bronzeThreshold'] as num?)?.toInt() ?? 0,
  silverThreshold: (json['silverThreshold'] as num?)?.toInt() ?? 101,
  goldThreshold: (json['goldThreshold'] as num?)?.toInt() ?? 251,
  diamondThreshold: (json['diamondThreshold'] as num?)?.toInt() ?? 501,
  pointsEnabled: json['pointsEnabled'] as bool? ?? true,
  earlyMinMinutes: (json['earlyMinMinutes'] as num?)?.toInt() ?? 10,
  autoAbsenceEnabled: json['autoAbsenceEnabled'] as bool? ?? true,
  autoAbsencePoints: (json['autoAbsencePoints'] as num?)?.toInt() ?? 1,
  exemptAdminsFromAutoAbsence:
      json['exemptAdminsFromAutoAbsence'] as bool? ?? true,
);

Map<String, dynamic> _$$AdminPointsSettingsModelImplToJson(
  _$AdminPointsSettingsModelImpl instance,
) => <String, dynamic>{
  'graceMinutes': instance.graceMinutes,
  'greenStep': instance.greenStep,
  'redStep': instance.redStep,
  'dailyGreenCap': instance.dailyGreenCap,
  'greenExpiryDays': instance.greenExpiryDays,
  'redExchangeRate': instance.redExchangeRate,
  'blackExchangeCost': instance.blackExchangeCost,
  'tieredRateEnabled': instance.tieredRateEnabled,
  'tieredThreshold': instance.tieredThreshold,
  'tieredRateAfter': instance.tieredRateAfter,
  'gpsRequiredForEarly': instance.gpsRequiredForEarly,
  'leaderboardIndividualEnabled': instance.leaderboardIndividualEnabled,
  'bronzeThreshold': instance.bronzeThreshold,
  'silverThreshold': instance.silverThreshold,
  'goldThreshold': instance.goldThreshold,
  'diamondThreshold': instance.diamondThreshold,
  'pointsEnabled': instance.pointsEnabled,
  'earlyMinMinutes': instance.earlyMinMinutes,
  'autoAbsenceEnabled': instance.autoAbsenceEnabled,
  'autoAbsencePoints': instance.autoAbsencePoints,
  'exemptAdminsFromAutoAbsence': instance.exemptAdminsFromAutoAbsence,
};

_$AdminPointsSettingsResponseModelImpl
_$$AdminPointsSettingsResponseModelImplFromJson(Map<String, dynamic> json) =>
    _$AdminPointsSettingsResponseModelImpl(
      value: json['value'] == null
          ? null
          : AdminPointsSettingsModel.fromJson(
              json['value'] as Map<String, dynamic>,
            ),
      isSuccess: json['isSuccess'] as bool?,
      successMessage: json['successMessage'] as String?,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$AdminPointsSettingsResponseModelImplToJson(
  _$AdminPointsSettingsResponseModelImpl instance,
) => <String, dynamic>{
  'value': instance.value,
  'isSuccess': instance.isSuccess,
  'successMessage': instance.successMessage,
  'errors': instance.errors,
};
