import 'package:expense_tracker/Features/expenses/presentation/view_model/models/expense_category.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CategoryGridSection extends StatelessWidget {
  const CategoryGridSection({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<ExpenseCategory> categories;
  final ExpenseCategory selectedCategory;
  final ValueChanged<ExpenseCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 95,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = category == selectedCategory;

        return InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: () => onCategorySelected(category),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white
                        : AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(
                    category.icon,
                    size: 25,
                    color: isSelected ? AppColors.primary : AppColors.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  category.label,
                  style: AppTextStyles.label.copyWith(
                    color: isSelected ? Colors.white : const Color(0xFF25252B),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
