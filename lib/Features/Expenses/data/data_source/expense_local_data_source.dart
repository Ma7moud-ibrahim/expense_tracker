import 'package:expense_tracker/Features/expenses/data/model/expense.dart';

abstract class ExpenseLocalDataSource {
  Future<void> addExpense(ExpenseModel expense);

  Future<List<ExpenseModel>> getExpenses();

  Future<void> deleteExpense(int id);
}
