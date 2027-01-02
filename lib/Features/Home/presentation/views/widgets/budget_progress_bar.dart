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
    final double progress = userBudget <= 0
        ? 0.0
        : (spent / userBudget).clamp(0.0, 1.0).toDouble();

    final bool isOverBudget = userBudget > 0 && spent > userBudget;

    return LinearProgressIndicator(
      value: progress,
      minHeight: 8,
      backgroundColor: Colors.white.withAlpha(64),
      valueColor: AlwaysStoppedAnimation<Color>(
        isOverBudget ? Colors.redAccent : Colors.white,
      ),
      borderRadius: BorderRadius.circular(8),
    );
  }
}
