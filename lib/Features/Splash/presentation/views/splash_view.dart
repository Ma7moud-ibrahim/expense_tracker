import 'package:expense_tracker/Features/splash/presentation/views/widgets/splash_view_boody.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: const SafeArea(child: SplashViewBoody()),
    );
  }
}
