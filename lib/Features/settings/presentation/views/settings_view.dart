import 'package:expense_tracker/Features/settings/presentation/views/widgets/settings_view_body.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.muted,
      body: const SafeArea(child: SettingsViewBody()),
    );
  }
}
