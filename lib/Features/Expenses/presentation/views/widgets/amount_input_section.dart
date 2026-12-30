import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AmountInputSection extends StatelessWidget {
  const AmountInputSection({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('EGP', style: AppTextStyles.chipSmall),

          Container(
            width: 200,
            color: Colors.green,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.center,
              style: AppTextStyles.amountInput,
              decoration: const InputDecoration(
                hintText: '0.00',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
