import 'package:expense_tracker/Features/Home/presentation/views/widgets/list_item_expenses.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/category_filters.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_budget_section.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_header.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeViewContent extends StatefulWidget {
  const HomeViewContent({super.key, required this.expenses});

  final List<ExpenseModel> expenses;

  @override
  State<HomeViewContent> createState() => _HomeViewContentState();
}

class _HomeViewContentState extends State<HomeViewContent> {
  ExpenseCategory? _selectedCategory;

  DateTime _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  String _formatCategory(ExpenseCategory category) {
    final name = category.name;
    return name[0].toUpperCase() + name.substring(1);
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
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

  // Get expenses for selected month and sort newest first.
  List<ExpenseModel> _getMonthlyExpenses() {
    final expenses = widget.expenses.where((expense) {
      return expense.date.year == _selectedMonth.year &&
          expense.date.month == _selectedMonth.month;
    }).toList();

    expenses.sort((a, b) => b.date.compareTo(a.date));

    return expenses;
  }

  // Calculate total spending for selected month.
  double _calculateMonthlySpent(List<ExpenseModel> expenses) {
    return expenses.fold<double>(0, (total, expense) => total + expense.amount);
  }

  // Filter selected month's expenses by category.
  List<ExpenseModel> _getFilteredExpenses(List<ExpenseModel> monthlyExpenses) {
    if (_selectedCategory == null) {
      return monthlyExpenses;
    }

    return monthlyExpenses
        .where((expense) => expense.category == _selectedCategory)
        .toList();
  }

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

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(15),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, size: 45, color: Colors.grey[400]),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppTextStyles.listItemTitle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.listItemSubtitle.copyWith(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final monthlyExpenses = _getMonthlyExpenses();

    final monthlySpent = _calculateMonthlySpent(monthlyExpenses);

    final filteredExpenses = _getFilteredExpenses(monthlyExpenses);

    final now = DateTime.now();

    final isCurrentMonth =
        _selectedMonth.year == now.year && _selectedMonth.month == now.month;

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

            // Month selector.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => _changeMonth(-1),
                  icon: const Icon(Icons.chevron_left),
                ),
                Text(
                  '${_getMonthName(_selectedMonth.month)} ${_selectedMonth.year}',
                  style: AppTextStyles.onPrimarySmall.copyWith(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: isCurrentMonth ? null : () => _changeMonth(1),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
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

            if (monthlyExpenses.isEmpty)
              _buildEmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'No expenses this month',
                message: 'Start tracking your expenses for this month.',
              )
            else if (filteredExpenses.isEmpty)
              _buildEmptyState(
                icon: Icons.filter_list_off,
                title: 'No expenses found',
                message: 'There are no expenses in this category.',
              )
            else
              ...filteredExpenses.take(5).map((expense) {
                return ListItemExpenses(
                  leading: _getCategoryIcon(expense.category),
                  title: expense.note?.trim().isNotEmpty == true
                      ? expense.note!.trim()
                      : 'Expense',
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
