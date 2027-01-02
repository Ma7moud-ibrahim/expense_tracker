import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';

class BudgetHistoryHelper {
  const BudgetHistoryHelper._();

  static String getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  static double calculateMonthlySpent(
    List<ExpenseModel> expenses,
    int month,
    int year,
  ) {
    return expenses
        .where(
          (expense) => expense.date.month == month && expense.date.year == year,
        )
        .fold<double>(0, (total, expense) => total + expense.amount);
  }

  static int calculatePercentage(double spent, double budget) {
    if (budget <= 0) return 0;
    return ((spent / budget) * 100).round();
  }

  static double calculateProgress(double spent, double budget) {
    if (budget <= 0) return 0;
    return (spent / budget).clamp(0.0, 1.0).toDouble();
  }
}
