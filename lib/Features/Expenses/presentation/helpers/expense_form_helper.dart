import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';

class ExpenseFormHelper {
  static Future<String?> saveExpense({
    required ExpensesCubit cubit,
    required String amountText,
    required String noteText,
    required ExpenseCategory category,
    required DateTime? date,
  }) async {
    // Validate amount
    final amount = double.tryParse(amountText.trim());

    if (amount == null || amount <= 0) {
      return 'Please enter a valid amount';
    }

    // Validate date
    if (date == null) {
      return 'Please select a date';
    }

    // Create ExpenseModel
    final expense = ExpenseModel(
      amount: amount,
      category: category,
      date: date,
      note: noteText.trim().isEmpty ? null : noteText.trim(),
    );

    // Save expense
    try {
      await cubit.addExpense(expense);

      final state = cubit.state;

      if (state is ExpensesFailure) {
        return state.errorMessage;
      }

      if (state is ExpensesLoaded) {
        return null;
      }

      return 'Something went wrong';
    } catch (e) {
      return e.toString();
    }
  }
}
