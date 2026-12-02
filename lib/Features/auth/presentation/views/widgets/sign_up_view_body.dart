import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/custom_field_text_view.dart';
import 'package:expense_tracker/core/widgets/feature_header.dart';

import 'package:flutter/material.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 39),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FeatureHeader(
              icon: Icons.attach_money,
              title: 'Create account',
              subtitle: 'Start tracking your expenses',
            ),
            CustomFieldTextView(
              hintText: 'Email',
              hintFeild: 'name@email.com',
              keyboardType: TextInputType.emailAddress,
            ),
            CustomFieldTextView(
              hintText: 'Password',
              hintFeild: 'Enter your password',
              suffix: Icons.visibility,
              keyboardType: TextInputType.visiblePassword,
            ),
            CustomFieldTextView(
              hintText: 'Confirm Password',
              hintFeild: 'Re-enter your password',
              suffix: Icons.visibility,
              keyboardType: TextInputType.visiblePassword,
            ),
            CustomButton(
              text: 'Sign Up',
              onPressed: () {},
              backgroundColor: AppColors.primary,
              colorText: Colors.white,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Already have an account?',
                  style: TextStyle(color: AppColors.text, fontSize: 16),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Sign in',
                    style: TextStyle(color: AppColors.primary, fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
