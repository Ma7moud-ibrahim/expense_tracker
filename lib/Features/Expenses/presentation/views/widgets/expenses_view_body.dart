import 'package:expense_tracker/Features/Expenses/presentation/view_model/expense_category.dart';
import 'package:expense_tracker/Features/Expenses/presentation/views/widgets/amount_input_section.dart';
import 'package:expense_tracker/Features/Expenses/presentation/views/widgets/category_grid_section.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/core/widgets/category_name.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/custom_field_text_view.dart';
import 'package:expense_tracker/core/widgets/date_picker_field.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ExpensesViewBody extends StatefulWidget {
  const ExpensesViewBody({super.key});

  @override
  State<ExpensesViewBody> createState() => _ExpensesViewBodyState();
}

class _ExpensesViewBodyState extends State<ExpensesViewBody> {
  int _selectedIndex = 0;

  final List<ExpenseCategory> _categories = const [
    ExpenseCategory(name: 'Food', icon: FontAwesomeIcons.utensils),
    ExpenseCategory(name: 'Transport', icon: FontAwesomeIcons.car),
    ExpenseCategory(name: 'Shopping', icon: FontAwesomeIcons.bagShopping),
    ExpenseCategory(name: 'Bills', icon: FontAwesomeIcons.bolt),
    ExpenseCategory(name: 'Health', icon: FontAwesomeIcons.heartPulse),
    ExpenseCategory(name: 'Fun', icon: FontAwesomeIcons.gamepad),
    ExpenseCategory(name: 'Study', icon: FontAwesomeIcons.bookOpen),
    ExpenseCategory(name: 'Other', icon: FontAwesomeIcons.ellipsis),
  ];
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
          selectedIndex: _selectedIndex,
          onCategorySelected: (index) {
            setState(() => _selectedIndex = index);
          },
        ),
        SizedBox(height: 16),
        DatePickerField(),
        CustomFieldTextView(
          hintText: 'Add a note',
          keyboardType: TextInputType.datetime,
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
