import 'package:expense_tracker/Features/stats/presentation/views/widgets/stats_view_body.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.muted,
      body: SafeArea(child: StatsViewBody()),
    );
  }
}
