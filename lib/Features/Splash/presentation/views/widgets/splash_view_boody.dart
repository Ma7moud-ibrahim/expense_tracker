import 'package:expense_tracker/Features/splash/presentation/views/widgets/onboarding_navigation_controls.dart';
import 'package:expense_tracker/Features/splash/presentation/views/widgets/onboarding_page.dart';
import 'package:flutter/material.dart';

class SplashViewBoody extends StatefulWidget {
  const SplashViewBoody({super.key});

  @override
  State<SplashViewBoody> createState() => _SplashViewBoodyState();
}

class _SplashViewBoodyState extends State<SplashViewBoody> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            controller: _pageController,
            children: const [
              Center(
                child: OnboardingPage(
                  icon: Icons.attach_money,
                  title: 'Welcome to Expense Tracker',
                  subtitle: 'Your personal finance companion',
                ),
              ),
              OnboardingPage(
                icon: Icons.trending_up,
                title: 'Track Your Income',
                subtitle: 'Log your salary and side income in seconds',
                chips: ['Salary', 'Freelance', 'Gifts'],
              ),
              OnboardingPage(
                icon: Icons.pie_chart_outline,
                title: 'Control Your Expenses',
                subtitle: 'Set a monthly budget and see where your money goes',
                chips: ['Food', 'Transport', 'Bills'],
              ),
            ],
          ),
        ),
        OnboardingNavigationControls(pageController: _pageController),
        const SizedBox(height: 30),
      ],
    );
  }
}
