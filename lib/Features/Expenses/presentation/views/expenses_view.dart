import 'package:expense_tracker/Features/Expenses/presentation/views/widgets/expenses_view_body.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AddExpensesView extends StatelessWidget {
  const AddExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: Text('Add Expense', style: AppTextStyles.monthTitle),
      ),
      body: const SafeArea(child: ExpensesViewBody()),
    );
  }
}
