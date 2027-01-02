import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/category_filters.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_budget_section.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_header.dart';
import 'package:expense_tracker/Features/home/presentation/helpers/home_expense_helper.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_month_selector.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/recent_expenses_section.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewContent extends StatefulWidget {
  const HomeViewContent({super.key, required this.expenses});

  final List<ExpenseModel> expenses;

  @override
  State<HomeViewContent> createState() => _HomeViewContentState();
}

class _HomeViewContentState extends State<HomeViewContent> {
  ExpenseCategory? _selectedCategory;
  DateTime _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  // Change month and load its budget.
  void _changeMonth(int value) {
    final newMonth = DateTime(
      _selectedMonth.year,
      _selectedMonth.month + value,
    );

    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);

    if (newMonth.isAfter(currentMonth)) return;

    setState(() {
      _selectedMonth = newMonth;
      _selectedCategory = null;
    });

    context.read<BudgetCubit>().getBudget(
      month: newMonth.month,
      year: newMonth.year,
    );
  }

  @override
  Widget build(BuildContext context) {
    final monthlyExpenses = HomeExpenseHelper.getMonthlyExpenses(
      widget.expenses,
      _selectedMonth,
    );
    final monthlySpent = HomeExpenseHelper.calculateMonthlySpent(
      monthlyExpenses,
    );
    final filteredExpenses = HomeExpenseHelper.getFilteredExpenses(
      monthlyExpenses,
      _selectedCategory,
    );

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 16,
          bottom: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              name: 'Ahmed',
              userImage: 'lib/core/assets/images/logo_app_Indigo.png',
            ),

            const SizedBox(height: 15),

            HomeMonthSelector(
              selectedMonth: _selectedMonth,
              onMonthChanged: _changeMonth,
            ),

            HomeBudgetSection(spent: monthlySpent),

            Center(
              child: CategoryFilters(
                selectedCategory: _selectedCategory,
                onCategorySelected: (category) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              ),
            ),

            const SizedBox(height: 25),
            RecentExpensesSection(
              monthlyExpenses: monthlyExpenses,
              filteredExpenses: filteredExpenses,
            ),
          ],
        ),
      ),
    );
  }
}
