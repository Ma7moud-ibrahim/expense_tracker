import 'package:expense_tracker/Features/settings/presentation/views/widgets/settings_tile.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          SettingsTile(
            icon: FontAwesomeIcons.circleInfo,
            title: 'About',
            value: 'Version 1.0',
          ),
          SettingsTile(
            icon: FontAwesomeIcons.rightFromBracket,
            title: 'Log out',
            value: '',
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
