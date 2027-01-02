import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/home/presentation/helpers/home_expense_helper.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_empty_state.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/list_item_expenses.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class RecentExpensesSection extends StatelessWidget {
  const RecentExpensesSection({
    super.key,
    required this.monthlyExpenses,
    required this.filteredExpenses,
  });

  final List<ExpenseModel> monthlyExpenses;
  final List<ExpenseModel> filteredExpenses;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          const HomeEmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'No expenses this month',
            message: 'Start tracking your expenses for this month.',
          )
        else if (filteredExpenses.isEmpty)
          const HomeEmptyState(
            icon: Icons.filter_list_off,
            title: 'No expenses found',
            message: 'There are no expenses in this category.',
          )
        else
          ...filteredExpenses.take(5).map((expense) {
            return ListItemExpenses(
              leading: HomeExpenseHelper.getCategoryIcon(expense.category),
              title: expense.note?.trim().isNotEmpty == true
                  ? expense.note!.trim()
                  : 'Expense',
              subtitle: HomeExpenseHelper.formatCategory(expense.category),
              trailing: -expense.amount,
              date: expense.date,
            );
          }),
      ],
    );
  }
}
