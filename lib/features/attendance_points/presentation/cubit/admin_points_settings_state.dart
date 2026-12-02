import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/admin_points_settings_model.dart';

part 'admin_points_settings_state.freezed.dart';

@freezed
class AdminPointsSettingsState with _$AdminPointsSettingsState {
  const factory AdminPointsSettingsState.initial() =
      AdminPointsSettingsInitial;
  const factory AdminPointsSettingsState.loading() =
      AdminPointsSettingsLoading;
  const factory AdminPointsSettingsState.loaded(
    AdminPointsSettingsModel settings,
  ) = AdminPointsSettingsLoaded;
  const factory AdminPointsSettingsState.saving(
    AdminPointsSettingsModel settings,
  ) = AdminPointsSettingsSaving;
  const factory AdminPointsSettingsState.saved(
    AdminPointsSettingsModel settings,
  ) = AdminPointsSettingsSaved;
  const factory AdminPointsSettingsState.error(String messageKey) =
      AdminPointsSettingsError;
}
