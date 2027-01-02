import 'package:expense_tracker/Features/budget/presentation/budget_history_view.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/views/set_budget_view.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BudgetCardActions extends StatelessWidget {
  const BudgetCardActions({super.key, required this.hasBudget});

  final bool hasBudget;

  @override
  Widget build(BuildContext context) {
    return Row(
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
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: Text(hasBudget ? 'Edit Budget' : 'Set Budget'),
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
    );
  }
}
