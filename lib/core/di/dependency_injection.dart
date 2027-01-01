import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:expense_tracker/Features/expenses/data/data_source/expense_database.dart';
import 'package:expense_tracker/Features/expenses/data/data_source/expense_local_data_source_imp.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository.dart';
import 'package:expense_tracker/Features/expenses/data/repos/expense_repository_impl.dart';

import 'package:expense_tracker/Features/budget/data/data_source/budget_local_data_source_impl.dart';
import 'package:expense_tracker/Features/budget/data/repos/budget_repository.dart';
import 'package:expense_tracker/Features/budget/data/repos/budget_repository_impl.dart';

// Singleton Database Instance
final ExpenseDatabase appDatabase = ExpenseDatabase.instance;

// Repository Providers
List<RepositoryProvider> get repositoryProviders => [
  RepositoryProvider<ExpenseRepository>(
    create: (context) {
      final localDataSource = ExpenseLocalDataSourceImpl(database: appDatabase);

      return ExpenseRepositoryImpl(localDataSource: localDataSource);
    },
  ),

  RepositoryProvider<BudgetRepository>(
    create: (context) {
      final localDataSource = BudgetLocalDataSourceImpl(database: appDatabase);

      return BudgetRepositoryImpl(localDataSource: localDataSource);
    },
  ),
];
