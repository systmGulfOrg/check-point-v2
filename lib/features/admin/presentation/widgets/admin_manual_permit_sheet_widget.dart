import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/manual_permit/admin_manual_permit_cubit.dart';
import 'admin_manual_permit_bloc_builder_widget.dart';

class AdminManualPermitSheetWidget extends StatefulWidget {
  const AdminManualPermitSheetWidget({super.key});

  static Future<bool?> show(BuildContext context) {
    final cubit = context.read<AdminManualPermitCubit>();
    cubit.loadEmployees();
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: const AdminManualPermitSheetWidget(),
      ),
    );
  }

  @override
  State<AdminManualPermitSheetWidget> createState() =>
      _AdminManualPermitSheetWidgetState();
}

class _AdminManualPermitSheetWidgetState
    extends State<AdminManualPermitSheetWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _reasonController;

  String? _selectedEmployeeId;
  String _permitType = 'LateArrival';
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 11, minute: 0);
  bool _autoApprove = true;

  static const _permitTypes = <String, String>{
    'LateArrival': 'permits.type.lateArrival',
    'EarlyDeparture': 'permits.type.earlyDeparture',
    'TemporaryExit': 'permits.type.temporaryExit',
  };

  @override
  void initState() {
    super.initState();
    _reasonController = TextEditingController();
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  String _formatTimeOfDay(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 180)),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
    );
    if (picked != null && mounted) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final employeeId = _selectedEmployeeId;
    if (employeeId == null || employeeId.isEmpty) {
      CustomSnackBar.showError(
        context,
        message: 'admin.permits.selectEmployee'.tr(context: context),
      );
      return;
    }

    final startMins = _startTime.hour * 60 + _startTime.minute;
    final endMins = _endTime.hour * 60 + _endTime.minute;
    if (endMins <= startMins) {
      CustomSnackBar.showError(
        context,
        message: 'admin.permits.invalidTimeRange'.tr(context: context),
      );
      return;
    }

    final cubit = context.read<AdminManualPermitCubit>();
    final errorKey = await cubit.submitManualPermit(
      employeeId: employeeId,
      date: _selectedDate,
      permitType: _permitType,
      startTime: _formatTimeOfDay(_startTime),
      endTime: _formatTimeOfDay(_endTime),
      reason: _reasonController.text.trim(),
      autoApprove: _autoApprove,
    );

    if (!mounted) return;
    if (errorKey == null) {
      CustomSnackBar.showSuccess(
        context,
        message: 'admin.permits.manualSuccess'.tr(context: context),
      );
      Navigator.pop(context, true);
    } else {
      CustomSnackBar.showError(context, message: errorKey.tr(context: context));
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.yMMMd(
      context.locale.toString(),
    ).format(_selectedDate);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        child: AdminManualPermitBlocBuilderWidget(
          builder: (context, {
            required employees,
            required isLoading,
            required isSubmitting,
            required errorKey,
          }) {
            return Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: AppSheetHandleWidget()),
                  hSpace(14),
                  Text(
                    'admin.permits.manualAdd'.tr(context: context),
                    style: AppTextStyles.font18Bold,
                  ),
                  hSpace(4),
                  Text(
                    'admin.permits.manualSubtitle'.tr(context: context),
                    style: AppTextStyles.font13Regular.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  hSpace(16),
                  if (isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(
                          color: AppColors.brandPrimary,
                        ),
                      ),
                    )
                  else if (errorKey != null)
                    AppErrorStateWidget(
                      messageKey: errorKey,
                      onRetry: context
                          .read<AdminManualPermitCubit>()
                          .loadEmployees,
                    )
                  else ...[
                    Text(
                      'admin.permits.selectEmployee'.tr(context: context),
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    hSpace(6),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedEmployeeId,
                      isExpanded: true,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.pageBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14.r),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                      ),
                      hint: Text(
                        'admin.permits.selectEmployee'.tr(context: context),
                        style: AppTextStyles.font13Regular.copyWith(
                          color: AppColors.placeholder,
                        ),
                      ),
                      items: employees
                          .where((e) => e.id != null)
                          .map(
                            (emp) => DropdownMenuItem<String>(
                              value: emp.id!,
                              child: Text(
                                emp.resolvedNameAr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.font14Medium,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _selectedEmployeeId = val),
                    ),
                    hSpace(14),
                    Text(
                      'admin.permits.type'.tr(context: context),
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    hSpace(8),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: _permitTypes.entries.map((entry) {
                        final selected = _permitType == entry.key;
                        return ChoiceChip(
                          label: Text(entry.value.tr(context: context)),
                          selected: selected,
                          selectedColor: AppColors.softBrandBackground,
                          labelStyle: AppTextStyles.font12SemiBold.copyWith(
                            color: selected
                                ? AppColors.brandPrimary
                                : AppColors.textSecondary,
                          ),
                          side: BorderSide(
                            color: selected
                                ? AppColors.brandPrimary
                                : AppColors.border,
                          ),
                          onSelected: (_) =>
                              setState(() => _permitType = entry.key),
                        );
                      }).toList(),
                    ),
                    hSpace(14),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: _pickDate,
                            borderRadius: BorderRadius.circular(14.r),
                            child: Container(
                              padding: EdgeInsets.all(12.r),
                              decoration: BoxDecoration(
                                color: AppColors.pageBackground,
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    size: 18.r,
                                    color: AppColors.brandPrimary,
                                  ),
                                  wSpace(8),
                                  Expanded(
                                    child: Text(
                                      formattedDate,
                                      style: AppTextStyles.font13Medium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    hSpace(12),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => _pickTime(isStart: true),
                            borderRadius: BorderRadius.circular(14.r),
                            child: Container(
                              padding: EdgeInsets.all(12.r),
                              decoration: BoxDecoration(
                                color: AppColors.pageBackground,
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.schedule_rounded,
                                    size: 18.r,
                                    color: AppColors.brandPrimary,
                                  ),
                                  wSpace(6),
                                  Expanded(
                                    child: Text(
                                      '${'admin.permits.startTime'.tr(context: context)}: ${_formatTimeOfDay(_startTime)}',
                                      style: AppTextStyles.font12Medium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        wSpace(10),
                        Expanded(
                          child: InkWell(
                            onTap: () => _pickTime(isStart: false),
                            borderRadius: BorderRadius.circular(14.r),
                            child: Container(
                              padding: EdgeInsets.all(12.r),
                              decoration: BoxDecoration(
                                color: AppColors.pageBackground,
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.schedule_rounded,
                                    size: 18.r,
                                    color: AppColors.textSecondary,
                                  ),
                                  wSpace(6),
                                  Expanded(
                                    child: Text(
                                      '${'admin.permits.endTime'.tr(context: context)}: ${_formatTimeOfDay(_endTime)}',
                                      style: AppTextStyles.font12Medium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    hSpace(14),
                    CustomTextFormField(
                      controller: _reasonController,
                      hintText: 'admin.permits.reason'.tr(context: context),
                      maxLines: 2,
                    ),
                    hSpace(8),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      activeThumbColor: AppColors.brandPrimary,
                      title: Text(
                        'admin.permits.autoApprove'.tr(context: context),
                        style: AppTextStyles.font14Medium,
                      ),
                      value: _autoApprove,
                      onChanged: (val) => setState(() => _autoApprove = val),
                    ),
                    hSpace(12),
                    CustomButton(
                      text: 'admin.permits.manualAdd'.tr(context: context),
                      isLoading: isSubmitting,
                      onTap: _submit,
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
