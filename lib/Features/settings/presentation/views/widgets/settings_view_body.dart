import 'package:expense_tracker/Features/settings/presentation/views/widgets/about_section.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/general_section.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/preferences_tile.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/profile_header_section.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        const ProfileHeaderSection(),
        Text(
          'GENERAL',
          style: AppTextStyles.subtitle.copyWith(
            color: Colors.blueGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const GeneralSection(),
        const SizedBox(height: 20),
        Text(
          'PREFERENCES',
          style: AppTextStyles.subtitle.copyWith(
            color: Colors.blueGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        PreferencesSection(),
        const SizedBox(height: 20),

        Text(
          'ABOUT',
          style: AppTextStyles.subtitle.copyWith(
            color: Colors.blueGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        AboutSection(),
      ],
    );
  }
}
