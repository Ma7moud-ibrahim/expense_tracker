import 'package:expense_tracker/Features/expenses/presentation/view_model/models/expense_category.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/amount_input_section.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/category_grid_section.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/core/widgets/category_name.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/custom_field_text_view.dart';
import 'package:expense_tracker/core/widgets/date_picker_field.dart';
import 'package:flutter/material.dart';

class ExpensesViewBody extends StatefulWidget {
  const ExpensesViewBody({super.key});

  @override
  State<ExpensesViewBody> createState() => _ExpensesViewBodyState();
}

class _ExpensesViewBodyState extends State<ExpensesViewBody> {
  ExpenseCategory _selectedCategory = ExpenseCategory.food;

  final List<ExpenseCategory> _categories = ExpenseCategory.values;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        Text('Add expense', style: AppTextStyles.monthTitle),

        AmountInputSection(),

        CategoryName(name: 'Category'),

        CategoryGridSection(
          categories: _categories,
          selectedCategory: _selectedCategory,
          onCategorySelected: (category) {
            setState(() {
              _selectedCategory = category;
            });
          },
        ),

        const SizedBox(height: 16),

        DatePickerField(),

        CustomFieldTextView(
          hintText: 'Add a note',
          keyboardType: TextInputType.text,
          hintFeild: 'Add a note',
        ),

        CustomButton(
          text: 'Save',
          onPressed: () {},
          backgroundColor: AppColors.primary,
          colorText: AppColors.background,
        ),
      ],
    );
  }
}
