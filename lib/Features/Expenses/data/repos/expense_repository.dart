import 'package:expense_tracker/Features/expenses/data/model/expense.dart';

abstract class ExpenseRepository {
  Future<List<ExpenseModel>> getExpense();
  Future<void> addExpence(ExpenseModel expense);
  Future<void> deleteExpence(String id);
}
