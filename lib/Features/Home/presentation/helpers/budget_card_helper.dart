class BudgetCardHelper {
  const BudgetCardHelper._();

  static String getStatusMessage(double spent, double budget) {
    if (budget <= 0) return 'No budget set';

    if (spent > budget) {
      return 'Over budget by EGP ${(spent - budget).toStringAsFixed(2)}';
    }

    final percentage = ((spent / budget) * 100).round();
    return '$percentage% of EGP ${budget.toStringAsFixed(2)} budget';
  }
}
