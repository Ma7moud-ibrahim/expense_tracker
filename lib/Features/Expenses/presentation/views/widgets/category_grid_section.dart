import 'package:expense_tracker/Features/expenses/presentation/view_model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/category_item_card.dart';
import 'package:flutter/material.dart';

class CategoryGridSection extends StatelessWidget {
  final List<ExpenseCategory> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const CategoryGridSection({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final item = categories[index];
            return CategoryItemCard(
              name: item.name,
              icon: item.icon,
              isSelected: index == selectedIndex,
              onTap: () => onCategorySelected(index),
            );
          },
        ),
      ],
    );
  }
}
