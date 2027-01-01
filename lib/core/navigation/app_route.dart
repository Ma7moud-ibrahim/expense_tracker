import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:expense_tracker/Features/Expenses/presentation/views/expenses_view.dart';
import 'package:expense_tracker/Features/Home/presentation/views/home_view.dart';
import 'package:expense_tracker/Features/Stats/presentation/views/stats_view.dart';
import 'package:expense_tracker/Features/budget/data/repos/budget_repository.dart';
import 'package:expense_tracker/Features/settings/presentation/views/settings_view.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoute extends StatefulWidget {
  const AppRoute({super.key});

  @override
  State<AppRoute> createState() => _AppRouteState();
}

class _AppRouteState extends State<AppRoute> {
  final PageController _pageController = PageController(initialPage: 0);

  final NotchBottomBarController _notchController = NotchBottomBarController(
    index: 0,
  );

  void _changePage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _openAddExpense(BuildContext context) async {
    final expensesCubit = context.read<ExpensesCubit>();

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: expensesCubit,
          child: const AddExpensesView(),
        ),
      ),
    );

    if (!mounted) return;

    expensesCubit.getExpense();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExpensesCubit>(
          create: (context) =>
              ExpensesCubit(context.read<ExpenseRepository>())..getExpense(),
        ),

        BlocProvider<BudgetCubit>(
          create: (context) => BudgetCubit(context.read<BudgetRepository>())
            ..getBudget(month: DateTime.now().month, year: DateTime.now().year),
        ),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            extendBody: true,
            body: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                _notchController.jumpTo(index);
              },
              children: const [HomeView(), StatsView(), SettingsView()],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _openAddExpense(context),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 4,
              shape: const CircleBorder(),
              child: const Icon(Icons.add, size: 30),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            bottomNavigationBar: AnimatedNotchBottomBar(
              notchBottomBarController: _notchController,
              color: Colors.white,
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
        },
      ),
    );
  }
}
