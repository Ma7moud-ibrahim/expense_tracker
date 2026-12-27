import 'package:expense_tracker/Features/settings/presentation/views/widgets/about_section.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/general_section.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/preferences_section.dart';
import 'package:expense_tracker/Features/settings/presentation/views/widgets/profile_header_section.dart';
import 'package:expense_tracker/core/widgets/category_name.dart';
import 'package:flutter/material.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        const ProfileHeaderSection(),
        CategoryName(name: 'GENERAL'),
        const SizedBox(height: 12),
        const GeneralSection(),
        const SizedBox(height: 20),
        CategoryName(name: 'PREFERENCES'),
        PreferencesSection(),
        const SizedBox(height: 20),

        CategoryName(name: 'ABOUT'),
        AboutSection(),
      ],
    );
  }
}
