import 'package:expense_tracker/Features/splash/presentation/views/widgets/splash_view_content.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
              Center(child: SplashViewContent()),
              Center(
                child: Text(
                  'Track Your Income',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Center(
                child: Text(
                  'Control Your Expenses',
                  style: TextStyle(color: Colors.white),
                ),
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

class OnboardingNavigationControls extends StatelessWidget {
  const OnboardingNavigationControls({
    super.key,
    required this._pageController,
  });

  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            _pageController.previousPage(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        SmoothPageIndicator(
          controller: _pageController,
          count: 3,
          effect: const WormEffect(
            dotColor: Colors.white54,
            activeDotColor: Colors.white,
            dotHeight: 8,
            dotWidth: 8,
          ),
        ),
        IconButton(
          onPressed: () {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          },
          icon: Icon(Icons.arrow_forward, color: Colors.white),
        ),
      ],
    );
  }
}
