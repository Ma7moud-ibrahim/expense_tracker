import 'package:expense_tracker/Features/stats/presentation/views/widgets/charts/category_expenses_chart.dart';
import 'package:expense_tracker/Features/stats/presentation/views/widgets/charts/monthly_expenses_chart.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.muted,
      body: SafeArea(child: StatsViewBody()),
    );
  }
}

class StatsViewBody extends StatelessWidget {
  const StatsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Stats", style: AppTextStyles.monthTitle),
          const SizedBox(height: 16),
          MonthlyExpensesChart(),
          const SizedBox(height: 24),

          CategoryExpensesChart(),
        ],
      ),
    );
  }
}
