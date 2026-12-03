import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';

class MonthlyExpensesChart extends StatelessWidget {
  const MonthlyExpensesChart({super.key});

  // Temporary sample data
  final List<double> expenses = const [45, 62, 38, 75, 52, 68];

  final List<String> months = const ['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov'];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Last 6 months',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B1D2A),
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            height: 150,
            child: BarChart(
              BarChartData(
                maxY: 85,
                minY: 0,
                alignment: BarChartAlignment.spaceAround,

                // Hide chart borders and grid lines
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),

                // Disable touch interaction for now
                barTouchData: BarTouchData(enabled: false),

                // Hide unnecessary titles
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  // Show month names at the bottom
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 25,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();

                        if (index < 0 || index >= months.length) {
                          return const SizedBox.shrink();
                        }

                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            months[index],
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF8A8FA3),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Draw the six bars
                barGroups: List.generate(expenses.length, (index) {
                  final isLastMonth = index == expenses.length - 1;

                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: expenses[index],
                        width: 34,
                        color: isLastMonth
                            ? AppColors.primary
                            : const Color(0xFFCBCBF3),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ],
                  );
                }),
              ),
              duration: const Duration(milliseconds: 500),
            ),
          ),
        ],
      ),
    );
  }
}
