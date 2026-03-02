import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class StatsRowWidget extends StatelessWidget {
  final ThemeData theme;
  final List<Map<String, dynamic>> examHistory;

  const StatsRowWidget({
    super.key,
    required this.theme,
    required this.examHistory,
  });

  @override
  Widget build(BuildContext context) {
    final passed = (examHistory).where((e) => e['passed'] == true).length;
    final avgScore = examHistory.isEmpty
        ? 0
        : (examHistory.map((e) => e['score'] as int).reduce((a, b) => a + b) /
                  examHistory.length)
              .round();

    final stats = [
      {
        'label': 'Total Exams',
        'value': '${examHistory.length}',
        'icon': 'assignment',
        'color': theme.colorScheme.primary,
      },
      {
        'label': 'Passed',
        'value': '$passed',
        'icon': 'check_circle',
        'color': AppTheme.successColor,
      },
      {
        'label': 'Avg Score',
        'value': '$avgScore%',
        'icon': 'bar_chart',
        'color': AppTheme.warningColor,
      },
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 1.w),
            padding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 2.w),
            decoration: BoxDecoration(
              color: (stat['color'] as Color).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: (stat['color'] as Color).withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: [
                CustomIconWidget(
                  iconName: stat['icon'] as String,
                  color: stat['color'] as Color,
                  size: 20,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  stat['value'] as String,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: stat['color'] as Color,
                  ),
                ),
                Text(
                  stat['label'] as String,
                  style: GoogleFonts.inter(
                    fontSize: 8.sp,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
