import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class ExamCardWidget extends StatelessWidget {
  final Map<String, dynamic> exam;
  final ThemeData theme;

  const ExamCardWidget({super.key, required this.exam, required this.theme});

  Color _difficultyColor(String diff) {
    switch (diff) {
      case 'Easy':
        return AppTheme.successColor;
      case 'Medium':
        return AppTheme.warningColor;
      case 'Hard':
        return AppTheme.errorLight;
      default:
        return AppTheme.secondaryLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = exam['status'] as String;
    final isAvailable = status == 'available';
    final difficulty = exam['difficulty'] as String;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CustomImageWidget(
                imageUrl: exam['image'] as String,
                width: 18.w,
                height: 18.w,
                fit: BoxFit.cover,
                semanticLabel: exam['semanticLabel'] as String,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          exam['title'] as String,
                          style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 0.3.h,
                        ),
                        decoration: BoxDecoration(
                          color: _difficultyColor(
                            difficulty,
                          ).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          difficulty,
                          style: GoogleFonts.inter(
                            fontSize: 8.sp,
                            fontWeight: FontWeight.w600,
                            color: _difficultyColor(difficulty),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    exam['subject'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 10.sp,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 0.8.h),
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'timer',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 13,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        '${exam['duration']} min',
                        style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      CustomIconWidget(
                        iconName: 'quiz',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 13,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        '${exam['questions']} Qs',
                        style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 0.8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'event',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 13,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            'Due: ${exam['dueDate']}',
                            style: GoogleFonts.inter(
                              fontSize: 10.sp,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      isAvailable
                          ? ElevatedButton(
                              onPressed: () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed('/exam-interface-screen');
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(18.w, 4.h),
                                padding: EdgeInsets.symmetric(horizontal: 3.w),
                              ),
                              child: Text(
                                'Start',
                                style: GoogleFonts.inter(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                          : Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 2.w,
                                vertical: 0.5.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.warningColor.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Upcoming',
                                style: GoogleFonts.inter(
                                  fontSize: 9.sp,
                                  color: AppTheme.warningColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
