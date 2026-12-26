import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Settings', style: AppTextStyles.monthTitle),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 20),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 26,
              child: Text(
                'MI',
                style: AppTextStyles.pageTitle.copyWith(color: Colors.white),
              ),
            ),
            title: Text('Mahmoud Ibrahm', style: AppTextStyles.pageTitle),
            subtitle: Text(
              'mahmoud@email.com',
              style: AppTextStyles.subtitle.copyWith(color: Colors.blueGrey),
            ),
            trailing: const FaIcon(
              FontAwesomeIcons.chevronRight,
              size: 16,
              color: Colors.blueGrey,
            ),
            onTap: () {},
          ),
        ),
      ],
    );
  }
}
