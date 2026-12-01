import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingNavigationControls extends StatelessWidget {
  const OnboardingNavigationControls({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pageController,
      builder: (context, child) {
        final currentPage = pageController.hasClients
            ? pageController.page?.round() ?? 0
            : 0;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Back Arrow
            SizedBox(
              width: 48,
              child: currentPage > 0
                  ? IconButton(
                      onPressed: () {
                        pageController.previousPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      },
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    )
                  : null,
            ),

            // Page Indicator
            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: const WormEffect(
                dotColor: Colors.white54,
                activeDotColor: Colors.white,
                dotHeight: 8,
                dotWidth: 8,
              ),
            ),

            // Next Arrow
            IconButton(
              onPressed: () {
                pageController.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              },
              icon: const Icon(Icons.arrow_forward, color: Colors.white),
            ),
          ],
        );
      },
    );
  }
}
