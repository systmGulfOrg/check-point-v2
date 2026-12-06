import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:check_point_v2/features/admin/presentation/widgets/admin_settings_section_card_widget.dart';
import '../cubit/ai_settings_cubit.dart';
import 'ai_settings_key_bloc_builder_widget.dart';
import 'ai_settings_toggle_bloc_builder_widget.dart';

/// "AI assistant" section of the admin settings: turn the assistant on or
/// off and set the company's API key. Shown only when the company has the
/// ai_assistant feature.
class AiSettingsWidget extends StatefulWidget {
  const AiSettingsWidget({super.key});

  @override
  State<AiSettingsWidget> createState() => _AiSettingsWidgetState();
}

class _AiSettingsWidgetState extends State<AiSettingsWidget> {
  late final TextEditingController keyController;

  @override
  void initState() {
    super.initState();
    keyController = TextEditingController();
    context.read<AiSettingsCubit>().load();
  }

  @override
  void dispose() {
    keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdminSettingsSectionCardWidget(
      sectionTitleKey: 'admin.settings.aiTitle',
      tiles: [
        const AiSettingsToggleBlocBuilderWidget(),
        AiSettingsKeyBlocBuilderWidget(controller: keyController),
      ],
    );
  }
}
