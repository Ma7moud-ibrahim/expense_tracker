part of 'expenses_cubit.dart';

sealed class ExpensesState {}

final class ExpensesInitial extends ExpensesState {}

final class ExpensesSuccess extends ExpensesState {}

final class ExpensesFailure extends ExpensesState {
  final String errorMessage;

  ExpensesFailure({required this.errorMessage});
}

final class ExpensesLoading extends ExpensesState {}

class ExpensesLoaded extends ExpensesState {
  final List<ExpenseModel> expenses;

  ExpensesLoaded(this.expenses);
}
