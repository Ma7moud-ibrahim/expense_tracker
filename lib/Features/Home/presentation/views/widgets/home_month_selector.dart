import 'package:expense_tracker/Features/home/presentation/helpers/home_expense_helper.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class HomeMonthSelector extends StatelessWidget {
  const HomeMonthSelector({
    super.key,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  final DateTime selectedMonth;
  final ValueChanged<int> onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrentMonth =
        selectedMonth.year == now.year && selectedMonth.month == now.month;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () => onMonthChanged(-1),
          icon: const Icon(Icons.chevron_left),
        ),
        Text(
          '${HomeExpenseHelper.getMonthName(selectedMonth.month)} '
          '${selectedMonth.year}',
          style: AppTextStyles.onPrimarySmall.copyWith(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        IconButton(
          onPressed: isCurrentMonth ? null : () => onMonthChanged(1),
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
