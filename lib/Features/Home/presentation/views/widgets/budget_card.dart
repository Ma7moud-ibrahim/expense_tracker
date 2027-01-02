import 'package:expense_tracker/Features/Home/presentation/views/widgets/budget_progress_bar.dart';
import 'package:expense_tracker/Features/budget/presentation/budget_history_view.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/views/set_budget_view.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key, required this.spent, required this.userBudget});

  final double spent;
  final double userBudget;

  @override
  Widget build(BuildContext context) {
    final percentage = userBudget <= 0
        ? 0
        : ((spent / userBudget) * 100).round();

    final isOverBudget = userBudget > 0 && spent > userBudget;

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
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: () {
                        final budgetCubit = context.read<BudgetCubit>();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: budgetCubit,
                              child: const SetBudgetView(),
                            ),
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        userBudget <= 0 ? 'Set Budget' : 'Edit Budget',
                      ),
                    ),
                    IconButton(
                      tooltip: 'Budget History',
                      onPressed: () {
                        final budgetCubit = context.read<BudgetCubit>();
                        final expensesCubit = context.read<ExpensesCubit>();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MultiBlocProvider(
                              providers: [
                                BlocProvider.value(value: budgetCubit),
                                BlocProvider.value(value: expensesCubit),
                              ],
                              child: const BudgetHistoryView(),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.history, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),

            Text(
              'EGP ${spent.toStringAsFixed(2)}',
              style: AppTextStyles.monthTotal.copyWith(color: Colors.white),
            ),

            BudgetProgressBar(spent: spent, userBudget: userBudget),

            Text(
              userBudget <= 0
                  ? 'No budget set'
                  : isOverBudget
                  ? 'Over budget by EGP ${(spent - userBudget).toStringAsFixed(2)}'
                  : '$percentage% of EGP ${userBudget.toStringAsFixed(2)} budget',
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
