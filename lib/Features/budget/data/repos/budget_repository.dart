import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';

abstract class BudgetRepository {
  Future<void> saveBudget(BudgetModel budget);

  Future<BudgetModel?> getBudget({required int month, required int year});
  Future<List<BudgetModel>> getAllBudgets();
}
