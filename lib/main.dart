import 'package:expense_tracker/Features/expenses/data/data_source/expense_local_data_source_imp.dart';
import 'package:expense_tracker/core/navigation/app_route.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/Features/expenses/data/data_source/expense_local_data_source.dart';
import 'package:expense_tracker/Features/expenses/data/data_source/expense_database.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ExpenseRepository>(
      create: (context) {
        final localDataSource = ExpenseLocalDataSourceImpl(
          database: ExpenseDatabase.instance,
        );

        return ExpenseRepositoryImpl(localDataSource: localDataSource);
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: buildTheme(),
        home: AppRoute(),
      ),
    );
  }
}
