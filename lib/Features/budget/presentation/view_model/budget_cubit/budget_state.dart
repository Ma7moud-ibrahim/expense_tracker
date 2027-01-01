import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';

abstract class BudgetState {}

class BudgetInitial extends BudgetState {}

class BudgetLoading extends BudgetState {}

class BudgetLoaded extends BudgetState {
  final BudgetModel? budget;

  BudgetLoaded(this.budget);
}

class BudgetSuccess extends BudgetState {}

class BudgetFailure extends BudgetState {
  final String errorMessage;

  BudgetFailure(this.errorMessage);
}
