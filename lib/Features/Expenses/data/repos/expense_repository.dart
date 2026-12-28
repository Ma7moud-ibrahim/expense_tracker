import 'package:expense_tracker/Features/expenses/data/model/expense.dart';

abstract class ExpenseRepository {
  Future<List<ExpenseModel>> getExpenses();
  Future<void> addExpense(ExpenseModel expense);
  Future<void> deleteExpense(int id);
}
