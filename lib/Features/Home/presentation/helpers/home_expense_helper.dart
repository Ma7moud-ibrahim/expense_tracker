import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeExpenseHelper {
  const HomeExpenseHelper._();

  static String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  static List<ExpenseModel> getMonthlyExpenses(
    List<ExpenseModel> expenses,
    DateTime month,
  ) {
    final monthlyExpenses = expenses.where((expense) {
      return expense.date.year == month.year &&
          expense.date.month == month.month;
    }).toList();

    monthlyExpenses.sort((a, b) => b.date.compareTo(a.date));
    return monthlyExpenses;
  }

  static List<ExpenseModel> getFilteredExpenses(
    List<ExpenseModel> monthlyExpenses,
    ExpenseCategory? selectedCategory,
  ) {
    if (selectedCategory == null) return monthlyExpenses;

    return monthlyExpenses
        .where((expense) => expense.category == selectedCategory)
        .toList();
  }

  static double calculateMonthlySpent(List<ExpenseModel> expenses) {
    return expenses.fold<double>(0, (total, expense) => total + expense.amount);
  }

  static String formatCategory(ExpenseCategory category) {
    final name = category.name;
    return name[0].toUpperCase() + name.substring(1);
  }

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

  static FaIconData getCategoryIcon(ExpenseCategory category) {
    switch (category.name.toLowerCase()) {
      case 'food':
        return FontAwesomeIcons.utensils;
      case 'transport':
      case 'transportation':
        return FontAwesomeIcons.car;
      case 'bills':
        return FontAwesomeIcons.bolt;
      default:
        return FontAwesomeIcons.wallet;
    }
  }
}
