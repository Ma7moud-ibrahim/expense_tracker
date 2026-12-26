import 'package:expense_tracker/core/theme/app_theme.dart';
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

class SettingsSwitchTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingsSwitchTile({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      title: Text(title),
      secondary: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.prown,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      activeThumbColor: const Color(0xFF5B5CE6),
    );
  }
}
