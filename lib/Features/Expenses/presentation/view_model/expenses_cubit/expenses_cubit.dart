import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'expenses_state.dart';

class ExpensesCubit extends Cubit<ExpensesState> {
  ExpensesCubit(this.expenseRepository) : super(ExpensesInitial());
  final ExpenseRepository expenseRepository;

  Future<void> getExpense() async {
    emit(ExpensesLoading());

    try {
      final expenses = await expenseRepository.getExpenses();
      emit(ExpensesLoaded(expenses));
    } catch (e) {
      emit(ExpensesFailure(errorMessage: e.toString()));
    }
  }

  Future<void> addExpense(ExpenseModel expense) async {
    emit(ExpensesLoading());

    try {
      await expenseRepository.addExpense(expense);
      await getExpense();
    } catch (e) {
      emit(ExpensesFailure(errorMessage: e.toString()));
    }
  }

  Future<void> deleteExpense(int expense) async {
    emit(ExpensesLoading());

    try {
      await expenseRepository.deleteExpense(expense);
      await getExpense();
    } catch (e) {
      emit(ExpensesFailure(errorMessage: e.toString()));
    }
  }
}
