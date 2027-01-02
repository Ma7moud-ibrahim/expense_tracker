import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/budget/presentation/helpers/budget_history_helper.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:flutter/material.dart';

class BudgetHistoryCard extends StatelessWidget {
  const BudgetHistoryCard({
    super.key,
    required this.budget,
    required this.expenses,
  });

  final BudgetModel budget;
  final List<ExpenseModel> expenses;

  @override
  Widget build(BuildContext context) {
    final spent = BudgetHistoryHelper.calculateMonthlySpent(
      expenses,
      budget.month,
      budget.year,
    );
    final remaining = budget.amount - spent;
    final percentage = BudgetHistoryHelper.calculatePercentage(
      spent,
      budget.amount,
    );
    final progress = BudgetHistoryHelper.calculateProgress(
      spent,
      budget.amount,
    );
    final isOverBudget = spent > budget.amount;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${BudgetHistoryHelper.getMonthName(budget.month)} '
                  '${budget.year}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  isOverBudget ? 'Over Budget' : 'Under Budget',
                  style: TextStyle(
                    color: isOverBudget ? Colors.red : Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _BudgetInfoRow(title: 'Budget', amount: budget.amount),
            _BudgetInfoRow(title: 'Spent', amount: spent),
            _BudgetInfoRow(
              title: isOverBudget ? 'Over Budget' : 'Remaining',
              amount: remaining.abs(),
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 9,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isOverBudget ? Colors.red : Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text('$percentage% Used'),
          ],
        ),
      ),
    );
  }
}

class _BudgetInfoRow extends StatelessWidget {
  const _BudgetInfoRow({required this.title, required this.amount});

  final String title;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            'EGP ${amount.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
