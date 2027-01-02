import 'package:expense_tracker/Features/Home/presentation/views/widgets/list_item_expenses.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/category_filters.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_budget_section.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_header.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeViewContent extends StatefulWidget {
  const HomeViewContent({super.key, required this.expenses});

  final List<ExpenseModel> expenses;

  @override
  State<HomeViewContent> createState() => _HomeViewContentState();
}

class _HomeViewContentState extends State<HomeViewContent> {
  ExpenseCategory? _selectedCategory;

  String _formatCategory(ExpenseCategory category) {
    final name = category.name;
    return name[0].toUpperCase() + name.substring(1);
  }

  FaIconData _getCategoryIcon(ExpenseCategory category) {
    switch (category.name.toLowerCase()) {
      case 'food':
        return FontAwesomeIcons.utensils;

      case 'transport':
      case 'transportation':
        return FontAwesomeIcons.car;

      case 'bills':
        return FontAwesomeIcons.bolt;

      default:
        return FontAwesomeIcons.wallet;
    }
  }

  double _calculateMonthlySpent() {
    final now = DateTime.now();

    debugPrint('Current Date: $now');

    for (final expense in widget.expenses) {
      debugPrint(
        'Expense Amount: ${expense.amount} | '
        'Expense Date: ${expense.date}',
      );
    }

    return widget.expenses
        .where(
          (expense) =>
              expense.date.year == now.year && expense.date.month == now.month,
        )
        .fold<double>(0, (total, expense) => total + expense.amount);
  }

  List<ExpenseModel> _getFilteredExpenses() {
    if (_selectedCategory == null) {
      return widget.expenses;
    }

    return widget.expenses
        .where((expense) => expense.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final monthlySpent = _calculateMonthlySpent();
    final filteredExpenses = _getFilteredExpenses();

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
              name: "Ahmed",
              month: 'January',
              userImage: 'lib/core/assets/images/logo_app_Indigo.png',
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

            Text(
              'Recent expenses',
              style: AppTextStyles.onPrimarySmall.copyWith(
                color: Colors.black,
                fontSize: 19,
                fontWeight: FontWeight.w600,
                fontFamily: 'Regular',
              ),
            ),

            const SizedBox(height: 10),

            if (filteredExpenses.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No expenses found'),
                ),
              )
            else
              ...filteredExpenses.take(5).map((expense) {
                return ListItemExpenses(
                  leading: _getCategoryIcon(expense.category),
                  title: expense.note?.trim().isNotEmpty == true
                      ? expense.note!
                      : _formatCategory(expense.category),
                  subtitle: _formatCategory(expense.category),
                  trailing: -expense.amount,
                );
              }),
          ],
        ),
      ),
    );
  }
}
