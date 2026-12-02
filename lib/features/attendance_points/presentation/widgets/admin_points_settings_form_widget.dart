import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../../data/models/admin_points_settings_model.dart';
import '../cubit/admin_points_settings_cubit.dart';
import 'admin_points_setting_number_field_widget.dart';

class AdminPointsSettingsFormWidget extends StatefulWidget {
  const AdminPointsSettingsFormWidget({
    required this.settings,
    required this.isSaving,
    super.key,
  });

  final AdminPointsSettingsModel settings;
  final bool isSaving;

  @override
  State<AdminPointsSettingsFormWidget> createState() =>
      _AdminPointsSettingsFormWidgetState();
}

class _AdminPointsSettingsFormWidgetState
    extends State<AdminPointsSettingsFormWidget> {
  final _formKey = GlobalKey<FormState>();

  late bool _pointsEnabled;
  late bool _autoAbsenceEnabled;
  late bool _exemptAdmins;
  late bool _gpsRequiredForEarly;

  late final TextEditingController _graceMinutesCtrl;
  late final TextEditingController _earlyMinMinutesCtrl;
  late final TextEditingController _greenStepCtrl;
  late final TextEditingController _dailyGreenCapCtrl;
  late final TextEditingController _greenExpiryDaysCtrl;
  late final TextEditingController _redStepCtrl;
  late final TextEditingController _redExchangeRateCtrl;
  late final TextEditingController _blackExchangeCostCtrl;
  late final TextEditingController _bronzeCtrl;
  late final TextEditingController _silverCtrl;
  late final TextEditingController _goldCtrl;
  late final TextEditingController _diamondCtrl;

  @override
  void initState() {
    super.initState();
    final s = widget.settings;
    _pointsEnabled = s.pointsEnabled;
    _autoAbsenceEnabled = s.autoAbsenceEnabled;
    _exemptAdmins = s.exemptAdminsFromAutoAbsence;
    _gpsRequiredForEarly = s.gpsRequiredForEarly;

    _graceMinutesCtrl = TextEditingController(text: '${s.graceMinutes}');
    _earlyMinMinutesCtrl = TextEditingController(text: '${s.earlyMinMinutes}');
    _greenStepCtrl = TextEditingController(text: '${s.greenStep}');
    _dailyGreenCapCtrl = TextEditingController(text: '${s.dailyGreenCap}');
    _greenExpiryDaysCtrl = TextEditingController(text: '${s.greenExpiryDays}');
    _redStepCtrl = TextEditingController(text: '${s.redStep}');
    _redExchangeRateCtrl = TextEditingController(text: '${s.redExchangeRate}');
    _blackExchangeCostCtrl = TextEditingController(
      text: '${s.blackExchangeCost}',
    );
    _bronzeCtrl = TextEditingController(text: '${s.bronzeThreshold}');
    _silverCtrl = TextEditingController(text: '${s.silverThreshold}');
    _goldCtrl = TextEditingController(text: '${s.goldThreshold}');
    _diamondCtrl = TextEditingController(text: '${s.diamondThreshold}');
  }

  @override
  void dispose() {
    _graceMinutesCtrl.dispose();
    _earlyMinMinutesCtrl.dispose();
    _greenStepCtrl.dispose();
    _dailyGreenCapCtrl.dispose();
    _greenExpiryDaysCtrl.dispose();
    _redStepCtrl.dispose();
    _redExchangeRateCtrl.dispose();
    _blackExchangeCostCtrl.dispose();
    _bronzeCtrl.dispose();
    _silverCtrl.dispose();
    _goldCtrl.dispose();
    _diamondCtrl.dispose();
    super.dispose();
  }

  int _parseInt(TextEditingController c, int fallback) =>
      int.tryParse(c.text.trim()) ?? fallback;

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final s = widget.settings;
    final bronze = _parseInt(_bronzeCtrl, s.bronzeThreshold);
    final silver = _parseInt(_silverCtrl, s.silverThreshold);
    final gold = _parseInt(_goldCtrl, s.goldThreshold);
    final diamond = _parseInt(_diamondCtrl, s.diamondThreshold);

    if (!(bronze < silver && silver < gold && gold < diamond)) {
      CustomSnackBar.showError(
        context,
        message: 'points.admin.invalidThresholds'.tr(context: context),
      );
      return;
    }

    final updated = s.copyWith(
      pointsEnabled: _pointsEnabled,
      autoAbsenceEnabled: _autoAbsenceEnabled,
      exemptAdminsFromAutoAbsence: _exemptAdmins,
      gpsRequiredForEarly: _gpsRequiredForEarly,
      graceMinutes: _parseInt(_graceMinutesCtrl, s.graceMinutes).clamp(0, 120),
      earlyMinMinutes: _parseInt(
        _earlyMinMinutesCtrl,
        s.earlyMinMinutes,
      ).clamp(0, 120),
      greenStep: _parseInt(_greenStepCtrl, s.greenStep).clamp(1, 100),
      dailyGreenCap: _parseInt(_dailyGreenCapCtrl, s.dailyGreenCap).clamp(
        1,
        500,
      ),
      greenExpiryDays: _parseInt(
        _greenExpiryDaysCtrl,
        s.greenExpiryDays,
      ).clamp(7, 365),
      redStep: _parseInt(_redStepCtrl, s.redStep).clamp(1, 100),
      redExchangeRate: _parseInt(
        _redExchangeRateCtrl,
        s.redExchangeRate,
      ).clamp(1, 20),
      blackExchangeCost: _parseInt(
        _blackExchangeCostCtrl,
        s.blackExchangeCost,
      ).clamp(1, 100),
      bronzeThreshold: bronze,
      silverThreshold: silver,
      goldThreshold: gold,
      diamondThreshold: diamond,
    );

    final cubit = context.read<AdminPointsSettingsCubit>();
    final errorKey = await cubit.save(updated);
    if (!mounted) return;
    if (errorKey == null) {
      CustomSnackBar.showSuccess(
        context,
        message: 'points.admin.settingsSaved'.tr(context: context),
      );
      Navigator.pop(context);
    } else {
      CustomSnackBar.showError(context, message: errorKey.tr(context: context));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCardContainerWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'points.admin.sectionGeneral'.tr(context: context),
                    style: AppTextStyles.font16Bold,
                  ),
                  hSpace(8),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.brandPrimary,
                    title: Text(
                      'points.admin.pointsEnabled'.tr(context: context),
                      style: AppTextStyles.font14Medium,
                    ),
                    value: _pointsEnabled,
                    onChanged: (val) => setState(() => _pointsEnabled = val),
                  ),
                  const Divider(),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.brandPrimary,
                    title: Text(
                      'points.admin.autoAbsenceEnabled'.tr(context: context),
                      style: AppTextStyles.font14Medium,
                    ),
                    value: _autoAbsenceEnabled,
                    onChanged: (val) =>
                        setState(() => _autoAbsenceEnabled = val),
                  ),
                  const Divider(),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.brandPrimary,
                    title: Text(
                      'points.admin.exemptAdmins'.tr(context: context),
                      style: AppTextStyles.font14Medium,
                    ),
                    value: _exemptAdmins,
                    onChanged: (val) => setState(() => _exemptAdmins = val),
                  ),
                  const Divider(),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.brandPrimary,
                    title: Text(
                      'points.admin.gpsRequired'.tr(context: context),
                      style: AppTextStyles.font14Medium,
                    ),
                    value: _gpsRequiredForEarly,
                    onChanged: (val) =>
                        setState(() => _gpsRequiredForEarly = val),
                  ),
                ],
              ),
            ),
            hSpace(14),
            AppCardContainerWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'points.admin.sectionRewardsPenalties'.tr(context: context),
                    style: AppTextStyles.font16Bold,
                  ),
                  hSpace(12),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.graceMinutes',
                    controller: _graceMinutesCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.earlyMinMinutes',
                    controller: _earlyMinMinutesCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.greenStep',
                    controller: _greenStepCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.dailyGreenCap',
                    controller: _dailyGreenCapCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.greenExpiryDays',
                    controller: _greenExpiryDaysCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.redStep',
                    controller: _redStepCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.redExchangeRate',
                    controller: _redExchangeRateCtrl,
                  ),
                  AdminPointsSettingNumberFieldWidget(
                    labelKey: 'points.admin.blackExchangeCost',
                    controller: _blackExchangeCostCtrl,
                  ),
                ],
              ),
            ),
            hSpace(14),
            AppCardContainerWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'points.admin.sectionTiers'.tr(context: context),
                    style: AppTextStyles.font16Bold,
                  ),
                  hSpace(12),
                  Row(
                    children: [
                      Expanded(
                        child: AdminPointsSettingNumberFieldWidget(
                          labelKey: 'points.tier.BRONZE',
                          controller: _bronzeCtrl,
                        ),
                      ),
                      wSpace(12),
                      Expanded(
                        child: AdminPointsSettingNumberFieldWidget(
                          labelKey: 'points.tier.SILVER',
                          controller: _silverCtrl,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AdminPointsSettingNumberFieldWidget(
                          labelKey: 'points.tier.GOLD',
                          controller: _goldCtrl,
                        ),
                      ),
                      wSpace(12),
                      Expanded(
                        child: AdminPointsSettingNumberFieldWidget(
                          labelKey: 'points.tier.DIAMOND',
                          controller: _diamondCtrl,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            hSpace(20),
            CustomButton(
              text: 'points.admin.saveSettings'.tr(context: context),
              isLoading: widget.isSaving,
              onTap: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
