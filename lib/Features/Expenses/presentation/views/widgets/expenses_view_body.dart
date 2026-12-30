import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/amount_input_section.dart';
import 'package:expense_tracker/Features/expenses/presentation/views/widgets/category_grid_section.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/core/widgets/category_name.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/custom_field_text_view.dart';
import 'package:expense_tracker/core/widgets/date_picker_field.dart';
import 'package:expense_tracker/core/widgets/show_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/Features/expenses/presentation/helpers/expense_form_helper.dart';

class ExpensesViewBody extends StatefulWidget {
  const ExpensesViewBody({super.key});

  @override
  State<ExpensesViewBody> createState() => _ExpensesViewBodyState();
}

class _ExpensesViewBodyState extends State<ExpensesViewBody> {
  final TextEditingController _amountController = TextEditingController();

  final TextEditingController _noteController = TextEditingController();

  ExpenseCategory _selectedCategory = ExpenseCategory.food;

  DateTime? _selectedDate;

  final List<ExpenseCategory> _categories = ExpenseCategory.values;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  // Save expense
  Future<void> _saveExpense() async {
    final cubit = context.read<ExpensesCubit>();

    final errorMessage = await ExpenseFormHelper.saveExpense(
      cubit: cubit,
      amountText: _amountController.text,
      noteText: _noteController.text,
      category: _selectedCategory,
      date: _selectedDate,
    );

    if (!mounted) return;

    if (errorMessage != null) {
      showMessage(errorMessage, context);
      return;
    }

    _amountController.clear();
    _noteController.clear();

    setState(() {
      _selectedCategory = ExpenseCategory.food;
      _selectedDate = null;
    });

    showMessage('Expense added successfully', context);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        Text('Add expense', style: AppTextStyles.monthTitle),

        AmountInputSection(controller: _amountController),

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

        DatePickerField(
          onChanged: (date) {
            _selectedDate = date;
          },
        ),

        CustomFieldTextView(
          controller: _noteController,
          hintText: 'Add a note',
          keyboardType: TextInputType.text,
          hintFeild: 'Add a note',
        ),

        CustomButton(
          text: 'Save',
          onPressed: _saveExpense,
          backgroundColor: AppColors.primary,
          colorText: AppColors.background,
        ),
      ],
    );
  }
}
