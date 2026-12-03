import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CategoryExpensesChart extends StatelessWidget {
  const CategoryExpensesChart({super.key});

  // Temporary sample data
  final List<_CategoryData> categories = const [
    _CategoryData(name: 'Food', percentage: 40, color: Color(0xFF5B5BD6)),
    _CategoryData(name: 'Transport', percentage: 25, color: Color(0xFF3DBE8B)),
    _CategoryData(name: 'Bills', percentage: 20, color: Color(0xFFE5484D)),
    _CategoryData(name: 'Other', percentage: 15, color: Color(0xFFCBCBF3)),
  ];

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
            'By category',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B1D2A),
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              // Donut chart
              SizedBox(
                width: 150,
                height: 150,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 1,
                    centerSpaceRadius: 42,
                    startDegreeOffset: 270,
                    borderData: FlBorderData(show: false),
                    pieTouchData: PieTouchData(enabled: false),

                    sections: categories.map((category) {
                      return PieChartSectionData(
                        value: category.percentage.toDouble(),
                        color: category.color,
                        radius: 39,
                        showTitle: false,
                        borderSide: BorderSide.none,
                      );
                    }).toList(),
                  ),
                  duration: const Duration(milliseconds: 500),
                ),
              ),

              const SizedBox(width: 12),

              // Categories legend
              Expanded(
                child: Column(
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: category.color,
                              shape: BoxShape.circle,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              category.name,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1B1D2A),
                              ),
                            ),
                          ),

                          Text(
                            '${category.percentage}%',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8A8FA3),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Category data model
class _CategoryData {
  final String name;
  final int percentage;
  final Color color;

  const _CategoryData({
    required this.name,
    required this.percentage,
    required this.color,
  });
}
