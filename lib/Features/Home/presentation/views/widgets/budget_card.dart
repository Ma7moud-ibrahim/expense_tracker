import 'package:expense_tracker/Features/Home/presentation/views/widgets/budget_progress_bar.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key, required this.spent, required this.userBudget});

  final double spent;
  final double userBudget;

  @override
  Widget build(BuildContext context) {
    final percentage = userBudget <= 0
        ? 0
        : ((spent / userBudget) * 100).round();

    return Container(
      height: 200,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Spent this month',
              style: AppTextStyles.onPrimarySmall.copyWith(
                color: Colors.white,
                fontSize: 19,
              ),
            ),
            Text(
              'EGP ${spent.toStringAsFixed(2)}',
              style: AppTextStyles.monthTotal.copyWith(color: Colors.white),
            ),
            BudgetProgressBar(spent: spent, userBudget: userBudget),
            Text(
              '$percentage% of EGP ${userBudget.toStringAsFixed(2)} budget',
              style: AppTextStyles.onPrimarySmall.copyWith(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
