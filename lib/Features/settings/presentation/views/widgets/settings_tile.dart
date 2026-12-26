import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SettingsTile extends StatelessWidget {
  final FaIconData icon;
  final String title;
  final String? value;
  final VoidCallback? onTap;
  final Color? iconColor;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.onTap,
    this.iconColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.prown,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(child: FaIcon(icon, color: iconColor, size: 18)),
      ),
      title: Text(
        title,
        style: AppTextStyles.subtitle.copyWith(
          color: Colors.black,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) ...[
            Text(
              value!,
              style: AppTextStyles.subtitle.copyWith(
                color: Colors.blueGrey,
                fontSize: 15,
              ),
            ),
            const SizedBox(width: 10),
          ],
          const FaIcon(
            FontAwesomeIcons.chevronRight,
            size: 15,
            color: Colors.blueGrey,
          ),
        ],
      ),
    );
  }
}
