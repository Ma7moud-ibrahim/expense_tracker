import 'package:expense_tracker/Features/home/presentation/helpers/home_expense_helper.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ExpenseDetails extends StatelessWidget {
  const ExpenseDetails({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
  });

  final String title;
  final String subtitle;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.listItemTitle.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: AppTextStyles.listItemSubtitle.copyWith(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 3),
        Text(
          HomeExpenseHelper.formatDate(date),
          style: AppTextStyles.listItemSubtitle.copyWith(
            fontSize: 11,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }
}
