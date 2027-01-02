import 'package:expense_tracker/Features/budget/presentation/helpers/budget_form_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BudgetAmountField extends StatelessWidget {
  const BudgetAmountField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
      decoration: const InputDecoration(
        labelText: 'Budget amount',
        hintText: 'Enter amount',
        prefixIcon: Icon(Icons.account_balance_wallet),
        border: OutlineInputBorder(),
      ),
      validator: BudgetFormHelper.validateAmount,
    );
  }
}
