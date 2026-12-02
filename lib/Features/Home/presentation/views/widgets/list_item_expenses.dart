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
  });

  final FaIconData leading;
  final String title;
  final String subtitle;
  final double trailing;
  @override
  Widget build(BuildContext context) {
    final bool isPositive = trailing >= 0;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),

      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(child: FaIcon(leading)),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.listItemTitle.copyWith(fontSize: 17),
                    ),
                    Text(
                      subtitle,
                      style: AppTextStyles.listItemSubtitle.copyWith(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              '${isPositive ? '+' : '-'}${trailing.abs().toStringAsFixed(2)}',
              style: AppTextStyles.listItemAmount.copyWith(
                fontSize: 17,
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
