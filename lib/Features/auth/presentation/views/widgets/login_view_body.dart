import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/custom_field_text_view.dart';
import 'package:expense_tracker/core/widgets/feature_header.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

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
              title: 'Welcome back',
              subtitle: 'Sign in to continue',
            ),
            CustomFieldTextView(
              hintText: 'Email',
              hintFeild: "name@email.com",
              keyboardType: TextInputType.emailAddress,
            ),
            CustomFieldTextView(
              hintText: 'Password',
              hintFeild: "Enter your password",
              suffix: Icons.visibility,
              keyboardType: TextInputType.visiblePassword,
            ),
            CustomButton(
              text: 'Login',
              onPressed: () {},
              backgroundColor: AppColors.primary,
              colorText: Colors.white,
            ),
            Text('or'),
            CustomButton(
              text: 'Sign in with Google',
              onPressed: () {},
              backgroundColor: Colors.white,
              colorText: Colors.black,
              icon: FontAwesomeIcons.google,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'No account? ',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                Text(
                  'Sign up',
                  style: AppTextStyles.listItemTitle.copyWith(
                    color: AppColors.primary,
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
