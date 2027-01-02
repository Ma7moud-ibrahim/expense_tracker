import 'package:expense_tracker/Features/budget/data/data_source/budget_local_data_source.dart';
import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/expenses/data/data_source/expense_database.dart';
import 'package:sqflite/sqflite.dart';

class BudgetLocalDataSourceImpl implements BudgetLocalDataSource {
  final ExpenseDatabase database;

  BudgetLocalDataSourceImpl({required this.database});

  @override
  Future<void> saveBudget(BudgetModel budget) async {
    final db = await database.database;

    await db.insert(
      'budgets',
      budget.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<BudgetModel?> getBudget({
    required int month,
    required int year,
  }) async {
    final db = await database.database;

    final result = await db.query(
      'budgets',
      where: 'month = ? AND year = ?',
      whereArgs: [month, year],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return BudgetModel.fromMap(result.first);
  }

  @override
  Future<List<BudgetModel>> getAllBudgets() async {
    final db = await database.database;

    final result = await db.query('budgets', orderBy: 'year DESC, month DESC');

    return result.map((map) {
      return BudgetModel.fromMap(map);
    }).toList();
  }
}
