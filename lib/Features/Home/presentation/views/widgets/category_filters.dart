import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:flutter/material.dart';

class CategoryFilters extends StatelessWidget {
  const CategoryFilters({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final ExpenseCategory? selectedCategory;
  final ValueChanged<ExpenseCategory?> onCategorySelected;

  String _formatCategory(String name) {
    return name[0].toUpperCase() + name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: const Text('All'),
              selected: selectedCategory == null,
              onSelected: (_) => onCategorySelected(null),
              showCheckmark: false,
              backgroundColor: Colors.white,
              selectedColor: Colors.indigo,
              labelStyle: TextStyle(
                color: selectedCategory == null ? Colors.white : Colors.black,
              ),
              shape: const StadiumBorder(),
              side: BorderSide.none,
            ),
          ),

          ...ExpenseCategory.values.map((category) {
            final isSelected = selectedCategory == category;

            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ChoiceChip(
                label: Text(_formatCategory(category.name)),
                selected: isSelected,
                onSelected: (_) => onCategorySelected(category),
                showCheckmark: false,
                backgroundColor: Colors.white,
                selectedColor: Colors.indigo,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
                shape: const StadiumBorder(),
                side: BorderSide.none,
              ),
            );
          }),
        ],
      ),
    );
  }
}
