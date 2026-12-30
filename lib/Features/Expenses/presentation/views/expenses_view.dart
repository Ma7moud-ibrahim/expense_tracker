import 'package:expense_tracker/Features/Expenses/presentation/views/widgets/expenses_view_body.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddExpensesView extends StatelessWidget {
  const AddExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocProvider(
        create: (context) => ExpensesCubit(context.read())..getExpense(),
        child: SafeArea(child: ExpensesViewBody()),
      ),
    );
  }
}
