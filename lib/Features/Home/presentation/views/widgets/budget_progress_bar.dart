import 'package:flutter/material.dart';

class BudgetProgressBar extends StatelessWidget {
  const BudgetProgressBar({
    super.key,
    required this.spent,
    required this.userBudget,
  });

  final double spent;
  final double userBudget;
  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: spent / userBudget,
      minHeight: 8,
      backgroundColor: Colors.white.withAlpha(64),
      valueColor: const AlwaysStoppedAnimation(Colors.white),
      borderRadius: BorderRadius.circular(8),
    );
  }
}
