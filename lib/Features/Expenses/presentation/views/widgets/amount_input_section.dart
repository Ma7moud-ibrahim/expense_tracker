import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AmountInputSection extends StatelessWidget {
  const AmountInputSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('EGB', style: AppTextStyles.chipSmall),
          Text('0.00', style: AppTextStyles.amountInput),
        ],
      ),
    );
  }
}
