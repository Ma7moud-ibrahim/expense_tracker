import 'package:expense_tracker/Features/expenses/data/data_source/expense_database.dart';
import 'package:expense_tracker/Features/expenses/data/data_source/expense_local_data_source.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';

class ExpenseLocalDataSourceImpl extends ExpenseLocalDataSource {
  final ExpenseDatabase database;

  ExpenseLocalDataSourceImpl({required this.database});

  @override
  Future<void> addExpense(ExpenseModel expense) async {
    final db = await database.database;

    await db.insert('expenses', expense.toMap());
  }

  @override
  Future<List<ExpenseModel>> getExpenses() async {
    final db = await database.database;

    final result = await db.query('expenses', orderBy: 'date DESC');

    return result.map((expense) => ExpenseModel.fromMap(expense)).toList();
  }

  @override
  Future<void> deleteExpense(int id) async {
    final db = await database.database;

    await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }
}
