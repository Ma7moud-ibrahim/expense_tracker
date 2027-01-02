import 'package:expense_tracker/Features/home/presentation/helpers/budget_card_helper.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/budget_card_actions.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/budget_progress_bar.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key, required this.spent, required this.userBudget});

  final double spent;
  final double userBudget;

  @override
  Widget build(BuildContext context) {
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Spent this month',
                  style: AppTextStyles.onPrimarySmall.copyWith(
                    color: Colors.white,
                    fontSize: 19,
                  ),
                ),
                BudgetCardActions(hasBudget: userBudget > 0),
              ],
            ),

            Text(
              'EGP ${spent.toStringAsFixed(2)}',
              style: AppTextStyles.monthTotal.copyWith(color: Colors.white),
            ),

            BudgetProgressBar(spent: spent, userBudget: userBudget),

            Text(
              BudgetCardHelper.getStatusMessage(spent, userBudget),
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
