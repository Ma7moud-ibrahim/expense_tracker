import 'package:expense_tracker/Features/home/presentation/views/widgets/expense_details.dart';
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

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _ExpenseLeadingIcon(icon: leading),
            const SizedBox(width: 12),
            Expanded(
              child: ExpenseDetails(
                title: title,
                subtitle: subtitle,
                date: date,
              ),
            ),
            const SizedBox(width: 8),
            _ExpenseAmount(amount: trailing),
          ],
        ),
      ),
    );
  }
}

class _ExpenseLeadingIcon extends StatelessWidget {
  const _ExpenseLeadingIcon({required this.icon});

  final FaIconData icon;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(child: FaIcon(icon));
  }
}

class _ExpenseAmount extends StatelessWidget {
  const _ExpenseAmount({required this.amount});

  final double amount;

  @override
  Widget build(BuildContext context) {
    final isPositive = amount >= 0;

    return Text(
      '${isPositive ? '+' : '-'}EGP ${amount.abs().toStringAsFixed(2)}',
      style: AppTextStyles.listItemAmount.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: isPositive ? Colors.green : Colors.red,
      ),
    );
  }
}
