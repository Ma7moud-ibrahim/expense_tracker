import 'package:expense_tracker/Features/Expenses/presentation/views/widgets/expenses_view_body.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AddExpensesView extends StatelessWidget {
  const AddExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: ExpensesViewBody()),
    );
  }
}
