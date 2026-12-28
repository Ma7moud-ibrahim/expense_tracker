import 'dart:convert';

import 'package:expense_tracker/Features/expenses/presentation/view_model/models/expense_category.dart';

class ExpenseModel {
  final int? id;
  final double amount;
  final String currency;
  final ExpenseCategory category;
  final DateTime date;
  final String? note;

  ExpenseModel({
    this.id,
    required this.amount,
    this.currency = 'EGP',
    required this.category,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'currency': currency,
      'category': category.name,
      'date': date.millisecondsSinceEpoch,
      'note': note,
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id']?.toInt(),
      amount: (map['amount'] as num).toDouble(),
      currency: map['currency'] ?? 'EGP',
      category: ExpenseCategory.values.firstWhere(
        (e) => e.name == map['category'],
        orElse: () => ExpenseCategory.other,
      ),
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      note: map['note'],
    );
  }

  // SharedPreferences
  String toJson() => json.encode(toMap());
  factory ExpenseModel.fromJson(String source) =>
      ExpenseModel.fromMap(json.decode(source));
}
