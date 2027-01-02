import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_state.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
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

  double _calculateMonthlySpent(
    List<ExpenseModel> expenses,
    int month,
    int year,
  ) {
    return expenses
        .where(
          (expense) => expense.date.month == month && expense.date.year == year,
        )
        .fold<double>(0, (total, expense) => total + expense.amount);
  }

  Widget _buildBudgetCard(BudgetModel budget, List<ExpenseModel> expenses) {
    final spent = _calculateMonthlySpent(expenses, budget.month, budget.year);

    final remaining = budget.amount - spent;

    final percentage = budget.amount <= 0
        ? 0
        : ((spent / budget.amount) * 100).round();

    final progress = budget.amount <= 0
        ? 0.0
        : (spent / budget.amount).clamp(0.0, 1.0).toDouble();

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
                  '${_getMonthName(budget.month)} ${budget.year}',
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

            _buildInfoRow('Budget', budget.amount),

            _buildInfoRow('Spent', spent),

            _buildInfoRow(
              isOverBudget ? 'Over Budget' : 'Remaining',
              remaining.abs(),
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

  Widget _buildInfoRow(String title, double amount) {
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

                    return _buildBudgetCard(budget, expenseState.expenses);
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
