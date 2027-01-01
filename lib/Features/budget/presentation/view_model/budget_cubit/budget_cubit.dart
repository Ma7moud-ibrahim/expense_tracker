import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/budget/data/repos/budget_repository.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_state.dart';

class BudgetCubit extends Cubit<BudgetState> {
  final BudgetRepository repository;

  BudgetCubit(this.repository) : super(BudgetInitial());

  Future<void> getBudget({required int month, required int year}) async {
    try {
      emit(BudgetLoading());

      final budget = await repository.getBudget(month: month, year: year);

      emit(BudgetLoaded(budget));
    } catch (e) {
      emit(BudgetFailure(e.toString()));
    }
  }

  Future<void> saveBudget(BudgetModel budget) async {
    try {
      emit(BudgetLoading());

      await repository.saveBudget(budget);

      emit(BudgetSuccess());

      await getBudget(month: budget.month, year: budget.year);
    } catch (e) {
      emit(BudgetFailure(e.toString()));
    }
  }
}
