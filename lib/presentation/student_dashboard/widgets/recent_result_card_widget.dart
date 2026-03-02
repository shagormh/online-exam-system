import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RecentResultCardWidget extends StatelessWidget {
  final Map<String, dynamic> result;
  final VoidCallback onLongPress;

  const RecentResultCardWidget({
    super.key,
    required this.result,
    required this.onLongPress,
  });

  Color _getGradeColor(String grade) {
    if (grade.startsWith('A')) return AppTheme.successColor;
    if (grade.startsWith('B')) return AppTheme.primaryLight;
    if (grade.startsWith('C')) return AppTheme.warningColor;
    return AppTheme.errorLight;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = (result["percentage"] as double?) ?? 0.0;
    final grade = result["grade"] as String? ?? "N/A";
    final trend = result["trend"] as String? ?? "up";
    final gradeColor = _getGradeColor(grade);
    final isPass = (result["status"] as String?) == "Pass";

    return GestureDetector(
      onLongPress: onLongPress,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Row(
            children: [
              Container(
                width: 11.w,
                height: 11.w,
                decoration: BoxDecoration(
                  color: gradeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  grade,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: gradeColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result["subject"] as String,
                      style: theme.textTheme.titleSmall,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    SizedBox(height: 0.5.h),
                    Row(
                      children: [
                        Text(
                          result["date"] as String,
                          style: theme.textTheme.bodySmall,
                        ),
                        SizedBox(width: 2.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 1.5.w,
                            vertical: 0.2.h,
                          ),
                          decoration: BoxDecoration(
                            color: isPass
                                ? AppTheme.successColor.withValues(alpha: 0.12)
                                : AppTheme.errorLight.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            result["status"] as String,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: isPass
                                  ? AppTheme.successColor
                                  : AppTheme.errorLight,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.8.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: percentage / 100,
                        minHeight: 5,
                        backgroundColor: theme.colorScheme.outline.withValues(
                          alpha: 0.3,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(gradeColor),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 3.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "${percentage.toStringAsFixed(0)}%",
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: gradeColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  CustomIconWidget(
                    iconName: trend == "up" ? 'trending_up' : 'trending_down',
                    color: trend == "up"
                        ? AppTheme.successColor
                        : AppTheme.errorLight,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
