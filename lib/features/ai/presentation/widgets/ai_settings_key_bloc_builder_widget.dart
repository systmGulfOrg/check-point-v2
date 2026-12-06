import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../cubit/ai_settings_cubit.dart';
import '../cubit/ai_settings_state.dart';

/// The API key field and its save button. Saving a key also turns the
/// assistant on.
class AiSettingsKeyBlocBuilderWidget extends StatelessWidget {
  const AiSettingsKeyBlocBuilderWidget({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AiSettingsCubit, AiSettingsState>(
      builder: (context, state) => Padding(
        padding: EdgeInsets.all(16.r),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomTextFormField(
                controller: controller,
                obscureText: true,
                enabled: state.settings != null,
                hintText:
                    state.settings?.apiKeyMasked ??
                    'admin.settings.aiKeyHint'.tr(context: context),
                prefixIcon: const Icon(Icons.key_outlined),
              ),
            ),
            wSpace(10),
            SizedBox(
              width: 96.w,
              child: CustomButton(
                text: 'admin.settings.aiSave'.tr(context: context),
                isLoading: state.saving,
                enabled: state.settings != null,
                onTap: () async {
                  final key = controller.text.trim();
                  if (key.isEmpty) {
                    CustomSnackBar.showError(
                      context,
                      message: 'admin.settings.aiKeyRequired'.tr(
                        context: context,
                      ),
                    );
                    return;
                  }
                  final saved = await context.read<AiSettingsCubit>().save(
                    enabled: true,
                    apiKey: key,
                  );
                  if (!saved || !context.mounted) return;
                  controller.clear();
                  CustomSnackBar.showSuccess(
                    context,
                    message: 'admin.settings.aiSaved'.tr(context: context),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
