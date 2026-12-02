import 'package:expense_tracker/Features/home/presentation/views/widgets/budget_progress_bar.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key});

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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Spent this month',
              style: AppTextStyles.onPrimarySmall.copyWith(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w400,
                fontFamily: 'Regular',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'EGP 8,420',
              style: AppTextStyles.monthTotal.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 10),
            BudgetProgressBar(spent: 8420, userBudget: 13500),
            const SizedBox(height: 10),
            Text(
              '63% of EGP 13,500 budget',
              style: AppTextStyles.onPrimarySmall.copyWith(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w400,
                fontFamily: 'Regular',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
