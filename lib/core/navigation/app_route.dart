import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:expense_tracker/Features/home/presentation/views/add_expense_view.dart';
import 'package:expense_tracker/Features/home/presentation/views/home_view.dart';
import 'package:expense_tracker/Features/stats/presentation/views/stats_view.dart';
import 'package:expense_tracker/Features/settings/presentation/views/settings_view.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AppRoute extends StatefulWidget {
  const AppRoute({super.key});

  @override
  State<AppRoute> createState() => _AppRouteState();
}

class _AppRouteState extends State<AppRoute> {
  // Controls the PageView
  final PageController _pageController = PageController(initialPage: 0);

  // Controls the selected item in the Bottom Bar
  final NotchBottomBarController _notchController = NotchBottomBarController(
    index: 0,
  );

  // App main pages
  final List<Widget> _pages = const [HomeView(), StatsView(), SettingsView()];

  // Navigate between main pages
  void _changePage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // Open Add Expense screen
  void _openAddExpense() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const AddExpenseView()));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          _notchController.jumpTo(index);
        },
        children: _pages,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExpense,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: AnimatedNotchBottomBar(
        notchBottomBarController: _notchController,
        color: Colors.grey.shade300,
        showLabel: true,
        textOverflow: TextOverflow.visible,
        maxLine: 1,
        shadowElevation: 5,
        kBottomRadius: 28,
        notchColor: AppColors.background,
        removeMargins: false,
        bottomBarWidth: 500,
        showShadow: false,
        durationInMilliSeconds: 300,
        itemLabelStyle: const TextStyle(fontSize: 10),
        elevation: 1,

        bottomBarItems: const [
          BottomBarItem(
            inActiveItem: Icon(Icons.home_filled, color: Colors.blueGrey),
            activeItem: Icon(Icons.home_filled, color: AppColors.primary),
            itemLabel: 'Home',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.bar_chart, color: Colors.blueGrey),
            activeItem: Icon(Icons.bar_chart, color: AppColors.primary),
            itemLabel: 'Stats',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.settings, color: Colors.blueGrey),
            activeItem: Icon(Icons.settings, color: AppColors.primary),
            itemLabel: 'Settings',
          ),
        ],

        onTap: _changePage,

        kIconSize: 24,
      ),
    );
  }
}
