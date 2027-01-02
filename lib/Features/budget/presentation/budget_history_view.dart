import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_state.dart';
import 'package:expense_tracker/Features/budget/presentation/views/widgets/budget_history_card.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BudgetHistoryView extends StatefulWidget {
  const BudgetHistoryView({super.key});

  @override
  State<BudgetHistoryView> createState() => _BudgetHistoryViewState();
}

class _BudgetHistoryViewState extends State<BudgetHistoryView> {
  @override
  void initState() {
    super.initState();
    context.read<BudgetCubit>().getAllBudgets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Budget History')),
      body: BlocBuilder<BudgetCubit, BudgetState>(
        builder: (context, budgetState) {
          if (budgetState is BudgetFailure) {
            return Center(child: Text(budgetState.errorMessage));
          }

          if (budgetState is! BudgetHistoryLoaded) {
            return const Center(child: CircularProgressIndicator());
          }

          return BlocBuilder<ExpensesCubit, ExpensesState>(
            builder: (context, expenseState) {
              if (expenseState is ExpensesLoading ||
                  expenseState is ExpensesInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (expenseState is ExpensesFailure) {
                return Center(child: Text(expenseState.errorMessage));
              }

              if (expenseState is ExpensesLoaded) {
                if (budgetState.budgets.isEmpty) {
                  return const Center(child: Text('No budget history found'));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: budgetState.budgets.length,
                  itemBuilder: (context, index) {
                    final budget = budgetState.budgets[index];
                    return BudgetHistoryCard(
                      budget: budget,
                      expenses: expenseState.expenses,
                    );
                  },
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}
