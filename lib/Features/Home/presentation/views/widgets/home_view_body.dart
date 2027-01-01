import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_view_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit, ExpensesState>(
      builder: (context, state) {
        if (state is ExpensesLoading || state is ExpensesInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ExpensesFailure) {
          return Center(child: Text(state.errorMessage));
        }

        if (state is ExpensesLoaded) {
          return HomeViewContent(expenses: state.expenses);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
