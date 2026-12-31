import 'package:expense_tracker/Features/Home/presentation/views/widgets/list_item_expenses.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_category.dart';
import 'package:expense_tracker/Features/expenses/data/model/expense_model.dart';
import 'package:expense_tracker/Features/expenses/presentation/view_model/expenses_cubit/expenses_cubit.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/budget_card.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/category_filters.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_header.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  ExpenseCategory? _selectedCategory;

  static const double _userBudget = 13500;

  String _formatCategory(ExpenseCategory category) {
    final name = category.name;
    return name[0].toUpperCase() + name.substring(1);
  }

  FaIconData _getCategoryIcon(ExpenseCategory category) {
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

  double _calculateMonthlySpent(List<ExpenseModel> expenses) {
    final now = DateTime.now();

    return expenses
        .where(
          (expense) =>
              expense.date.year == now.year && expense.date.month == now.month,
        )
        .fold<double>(0, (total, expense) => total + expense.amount);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit, ExpensesState>(
      builder: (context, state) {
        if (state is ExpensesLoading || state is ExpensesInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ExpensesFailure) {
          return Center(child: Text(state.errorMessage));
        }

        if (state is ExpensesLoaded) {
          final expenses = state.expenses;

          final monthlySpent = _calculateMonthlySpent(expenses);

          final filteredExpenses = _selectedCategory == null
              ? expenses
              : expenses
                    .where((expense) => expense.category == _selectedCategory)
                    .toList();

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 16,
                bottom: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(
                    name: "Ahmed",
                    month: 'January',
                    userImage: 'lib/core/assets/images/logo_app_Indigo.png',
                  ),

                  BudgetCard(spent: monthlySpent, userBudget: _userBudget),

                  Center(
                    child: CategoryFilters(
                      selectedCategory: _selectedCategory,
                      onCategorySelected: (category) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    'Recent expenses',
                    style: AppTextStyles.onPrimarySmall.copyWith(
                      color: Colors.black,
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Regular',
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (filteredExpenses.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('No expenses found'),
                      ),
                    )
                  else
                    ...filteredExpenses.take(5).map((expense) {
                      return ListItemExpenses(
                        leading: _getCategoryIcon(expense.category),
                        title: expense.note?.trim().isNotEmpty == true
                            ? expense.note!
                            : _formatCategory(expense.category),
                        subtitle: _formatCategory(expense.category),
                        trailing: -expense.amount,
                      );
                    }),
                ],
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
