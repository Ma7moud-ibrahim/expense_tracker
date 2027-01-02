import 'package:expense_tracker/Features/budget/data/model/budget_model.dart';
import 'package:expense_tracker/Features/budget/presentation/helpers/budget_form_helper.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_cubit.dart';
import 'package:expense_tracker/Features/budget/presentation/view_model/budget_cubit/budget_state.dart';
import 'package:expense_tracker/Features/budget/presentation/views/widgets/budget_amount_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SetBudgetView extends StatefulWidget {
  const SetBudgetView({super.key});

  @override
  State<SetBudgetView> createState() => _SetBudgetViewState();
}

class _SetBudgetViewState extends State<SetBudgetView> {
  final TextEditingController _budgetController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    final state = context.read<BudgetCubit>().state;

    if (state is BudgetLoaded && state.budget != null) {
      _budgetController.text = state.budget!.amount.toString();
    }
  }

  void _saveBudget() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final amount = BudgetFormHelper.parseAmount(_budgetController.text);

    final now = DateTime.now();

    final budget = BudgetModel(
      amount: amount,
      month: now.month,
      year: now.year,
    );

    context.read<BudgetCubit>().saveBudget(budget);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BudgetCubit, BudgetState>(
      listener: (context, state) {
        if (state is BudgetSuccess) {
          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Budget saved successfully')),
          );
        }

        if (state is BudgetFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Set Monthly Budget')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'What is your monthly budget?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                const Text('Enter the amount you want to spend this month.'),

                const SizedBox(height: 30),

                BudgetAmountField(controller: _budgetController),

                const SizedBox(height: 30),

                BlocBuilder<BudgetCubit, BudgetState>(
                  builder: (context, state) {
                    final isLoading = state is BudgetLoading;

                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _saveBudget,
                        child: isLoading
                            ? const CircularProgressIndicator()
                            : const Text('Save Budget'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
