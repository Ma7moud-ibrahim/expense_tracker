import 'package:flutter/material.dart';

enum ExpenseCategory {
  food('Food', Icons.restaurant),
  transport('Transport', Icons.directions_car),
  shopping('Shopping', Icons.shopping_bag),
  bills('Bills', Icons.bolt),
  health('Health', Icons.medical_services),
  fun('Fun', Icons.sports_esports),
  study('Study', Icons.menu_book),
  other('Other', Icons.more_horiz);

  final String label;
  final IconData icon;

  const ExpenseCategory(this.label, this.icon);
}
