class BudgetFormHelper {
  const BudgetFormHelper._();

  static String? validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your budget';
    }

    final amount = double.tryParse(value.trim());
    if (amount == null || amount <= 0) {
      return 'Enter a valid amount greater than zero';
    }

    return null;
  }

  static double parseAmount(String value) {
    return double.parse(value.trim());
  }
}
