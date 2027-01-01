import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_state.dart';
import 'package:expense_tracker/Features/Home/presentation/views/widgets/budget_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBudgetSection extends StatelessWidget {
  const HomeBudgetSection({super.key, required this.spent});

  final double spent;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BudgetCubit, BudgetState>(
      builder: (context, state) {
        if (state is BudgetLoading || state is BudgetInitial) {
          return const SizedBox(
            height: 200,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is BudgetFailure) {
          return Center(child: Text(state.errorMessage));
        }

        if (state is BudgetLoaded) {
          return BudgetCard(
            spent: spent,
            userBudget: state.budget?.amount ?? 0,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
