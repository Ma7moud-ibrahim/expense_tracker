import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SplashViewContent extends StatelessWidget {
  const SplashViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'lib/core/assets/images/logo_app_Indigo.png',
          width: 150,
          height: 150,
        ),
        const SizedBox(height: 16),
        Text('Expense Tracker', style: AppTextStyles.screenTitleOnPrimary),
        const SizedBox(height: 8),
        Text(
          'Track every pound, simply',
          style: AppTextStyles.subtitle.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
