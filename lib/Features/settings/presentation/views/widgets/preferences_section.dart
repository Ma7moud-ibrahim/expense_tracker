import 'package:expense_tracker/Features/settings/presentation/views/widgets/preferences_tile.dart';
import 'package:expense_tracker/core/widgets/section_divider.dart';
import 'package:flutter/material.dart';

class PreferencesSection extends StatefulWidget {
  const PreferencesSection({super.key});

  @override
  State<PreferencesSection> createState() => _PreferencesSectionState();
}

class _PreferencesSectionState extends State<PreferencesSection> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          SettingsSwitchTile(
            title: 'Notifications',
            icon: Icons.notifications_none,
            value: _notificationsEnabled,
            onChanged: (bool newValue) {
              setState(() => _notificationsEnabled = newValue);
            },
          ),
          SectionDivider(),
          SettingsSwitchTile(
            title: 'Dark mode',
            icon: Icons.dark_mode_outlined,
            value: _darkModeEnabled,
            onChanged: (bool newValue) {
              setState(() => _darkModeEnabled = newValue);
            },
          ),
        ],
      ),
    );
  }
}
