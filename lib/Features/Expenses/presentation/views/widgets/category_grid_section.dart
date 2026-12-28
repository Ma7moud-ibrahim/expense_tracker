import 'package:expense_tracker/Features/expenses/presentation/view_model/models/expense_category.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/category_item_card.dart';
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

        return CategoryItemCard(
          name: category.label,
          icon: category.icon,
          isSelected: category == selectedCategory,
          onTap: () => onCategorySelected(category),
        );
      },
    );
  }
}
