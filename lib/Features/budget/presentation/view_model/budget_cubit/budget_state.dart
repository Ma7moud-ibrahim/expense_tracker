import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';

abstract class BudgetState {}

class BudgetInitial extends BudgetState {}

class BudgetLoading extends BudgetState {}

class BudgetLoaded extends BudgetState {
  final BudgetModel? budget;

  BudgetLoaded(this.budget);
}

class BudgetHistoryLoaded extends BudgetLoaded {
  final List<BudgetModel> budgets;

  BudgetHistoryLoaded({
    required BudgetModel? currentBudget,
    required this.budgets,
  }) : super(currentBudget);
}

class BudgetSuccess extends BudgetState {}

class BudgetFailure extends BudgetState {
  final String errorMessage;

  BudgetFailure(this.errorMessage);
}
