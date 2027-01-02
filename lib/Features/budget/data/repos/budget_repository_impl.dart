import 'package:expense_tracker/Features/budget/data/data_source/budget_local_data_source.dart';
import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/budget/data/repos/budget_repository.dart';

class BudgetRepositoryImpl extends BudgetRepository {
  final BudgetLocalDataSource localDataSource;

  BudgetRepositoryImpl({required this.localDataSource});

  @override
  Future<void> saveBudget(BudgetModel budget) async {
    await localDataSource.saveBudget(budget);
  }

  @override
  Future<BudgetModel?> getBudget({
    required int month,
    required int year,
  }) async {
    return await localDataSource.getBudget(month: month, year: year);
  }

  @override
  Future<List<BudgetModel>> getAllBudgets() async {
    return await localDataSource.getAllBudgets();
  }
}
