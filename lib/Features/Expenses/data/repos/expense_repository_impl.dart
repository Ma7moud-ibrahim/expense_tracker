import 'package:expense_tracker/Features/expenses/data/data_source/expense_local_data_source.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository.dart';

class ExpenseRepositoryImpl extends ExpenseRepository {
  final ExpenseLocalDataSource localDataSource;

  ExpenseRepositoryImpl({required this.localDataSource});

  @override
  Future<void> addExpense(ExpenseModel expense) async {
    await localDataSource.addExpense(expense);
  }

  @override
  Future<List<ExpenseModel>> getExpenses() async {
    return await localDataSource.getExpenses();
  }

  @override
  Future<void> deleteExpense(int id) async {
    await localDataSource.deleteExpense(id);
  }
}
