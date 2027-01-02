import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ListItemExpenses extends StatelessWidget {
  const ListItemExpenses({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.date,
  });

  final FaIconData leading;
  final String title;
  final String subtitle;
  final double trailing;
  final DateTime date;

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = trailing >= 0;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(child: FaIcon(leading)),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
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
                    _formatDate(date),
                    style: AppTextStyles.listItemSubtitle.copyWith(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Text(
              '${isPositive ? '+' : '-'}EGP ${trailing.abs().toStringAsFixed(2)}',
              style: AppTextStyles.listItemAmount.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isPositive ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
