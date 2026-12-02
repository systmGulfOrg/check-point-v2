import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';

class AdminCancelPointReasonDialogWidget extends StatefulWidget {
  const AdminCancelPointReasonDialogWidget({super.key});

  static Future<String?> show(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (_) => const AdminCancelPointReasonDialogWidget(),
    );
  }

  @override
  State<AdminCancelPointReasonDialogWidget> createState() =>
      _AdminCancelPointReasonDialogWidgetState();
}

class _AdminCancelPointReasonDialogWidgetState
    extends State<AdminCancelPointReasonDialogWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _reasonController;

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

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.pop(context, _reasonController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cardBackground,
      surfaceTintColor: AppColors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      title: Text(
        'points.admin.cancelReasonTitle'.tr(context: context),
        style: AppTextStyles.font16Bold,
      ),
      content: Form(
        key: _formKey,
        child: CustomTextFormField(
          controller: _reasonController,
          hintText: 'points.admin.cancelReasonHint'.tr(context: context),
          maxLines: 3,
          validator: (v) {
            if (v == null || v.trim().length < 3) {
              return 'points.admin.cancelReasonHint'.tr(context: context);
            }
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('common.cancel'.tr(context: context)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.brandPrimary,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          onPressed: _submit,
          child: Text('common.confirm'.tr(context: context)),
        ),
      ],
    );
  }
}
