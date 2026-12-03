import 'package:expense_tracker/Features/home/presentation/views/widgets/Category_filters.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/budget_card.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/home_header.dart';
import 'package:expense_tracker/Features/home/presentation/views/widgets/list_item_expenses.dart';
import 'package:expense_tracker/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              name: "Ahmed",
              month: 'January',
              userImage: 'lib/core/assets/images/logo_app_Indigo.png',
            ),
            BudgetCard(),
            Center(child: CategoryFilters()),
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
            ListItemExpenses(
              leading: FontAwesomeIcons.utensils,
              title: 'Lunch',
              subtitle: 'Food',
              trailing: -50.0,
            ),
            ListItemExpenses(
              leading: FontAwesomeIcons.car,
              title: 'Uber',
              subtitle: 'Transportation',
              trailing: 50.0,
            ),
            ListItemExpenses(
              leading: FontAwesomeIcons.bolt,
              title: 'Electricity',
              subtitle: 'Bills',
              trailing: -100,
            ),
            ListItemExpenses(
              leading: FontAwesomeIcons.wallet,
              title: 'Salary',
              subtitle: 'Income',
              trailing: 300,
            ),
          ],
        ),
      ),
    );
  }
}
