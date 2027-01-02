import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';

abstract class BudgetLocalDataSource {
  Future<void> saveBudget(BudgetModel budget);

  Future<BudgetModel?> getBudget({required int month, required int year});
  Future<List<BudgetModel>> getAllBudgets();
}
