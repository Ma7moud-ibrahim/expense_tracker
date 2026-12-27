import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CategoryName extends StatelessWidget {
  const CategoryName({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      style: AppTextStyles.subtitle.copyWith(
        color: Colors.blueGrey,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
