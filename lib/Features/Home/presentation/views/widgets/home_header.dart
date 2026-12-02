import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.month,
    required this.userImage,
  });

  final String name;
  final String month;
  final String userImage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, $name',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.text.withAlpha(170),
              ),
            ),
            Text(month, style: AppTextStyles.monthTitle),
          ],
        ),
        CircleAvatar(radius: 30, backgroundImage: AssetImage(userImage)),
      ],
    );
  }
}
