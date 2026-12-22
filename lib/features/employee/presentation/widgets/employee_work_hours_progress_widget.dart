import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';

class EmployeeWorkHoursProgressWidget extends StatefulWidget {
  const EmployeeWorkHoursProgressWidget({
    required this.requiredWorkMinutes,
    required this.isCheckedIn,
    required this.hasCheckedOut,
    this.clockInTime,
    this.workedMinutes,
    super.key,
  });

  final int? requiredWorkMinutes;
  final bool isCheckedIn;
  final bool hasCheckedOut;
  final String? clockInTime;
  final int? workedMinutes;

  @override
  State<EmployeeWorkHoursProgressWidget> createState() =>
      _EmployeeWorkHoursProgressWidgetState();
}

class _EmployeeWorkHoursProgressWidgetState
    extends State<EmployeeWorkHoursProgressWidget> {
  Timer? timer;
  int liveWorkedMinutes = 0;

  @override
  void initState() {
    super.initState();
    _refresh();
    timer = Timer.periodic(const Duration(minutes: 1), (_) => _refresh());
  }

  @override
  void didUpdateWidget(covariant EmployeeWorkHoursProgressWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.clockInTime != widget.clockInTime ||
        oldWidget.workedMinutes != widget.workedMinutes ||
        oldWidget.isCheckedIn != widget.isCheckedIn ||
        oldWidget.hasCheckedOut != widget.hasCheckedOut) {
      _refresh();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _refresh() {
    final required = widget.requiredWorkMinutes;
    if (required == null || required <= 0) return;
    final stored = widget.workedMinutes ?? 0;
    final current = widget.isCheckedIn && !widget.hasCheckedOut
        ? _minutesSince(widget.clockInTime) ?? stored
        : stored;
    if (mounted) setState(() => liveWorkedMinutes = current.clamp(0, required));
  }

  int? _minutesSince(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) {
      return DateTime.now().difference(parsed.toLocal()).inMinutes;
    }
    final parts = raw.split(':');
    if (parts.length < 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day, hour, minute);
    return now.difference(start).inMinutes;
  }

  String _format(int minutes) {
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return '${hours}h ${mins.toString().padLeft(2, '0')}m';
  }

  @override
  Widget build(BuildContext context) {
    final required = widget.requiredWorkMinutes;
    if (required == null || required <= 0) return const SizedBox.shrink();
    final remaining = (required - liveWorkedMinutes).clamp(0, required);
    final progress = (liveWorkedMinutes / required).clamp(0.0, 1.0);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.pageBackground,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('employee.home.workHours'.tr(), style: AppTextStyles.font12Bold),
              Text('${_format(liveWorkedMinutes)} / ${_format(required)}', style: AppTextStyles.font12Bold),
            ],
          ),
          hSpace(8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              minHeight: 8.h,
              value: progress,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.brandPrimary),
            ),
          ),
          hSpace(6),
          Text(
            remaining == 0
                ? 'employee.home.workHoursCompleted'.tr()
                : 'employee.home.workHoursRemaining'.tr(args: [_format(remaining)]),
            style: AppTextStyles.font11Regular.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
