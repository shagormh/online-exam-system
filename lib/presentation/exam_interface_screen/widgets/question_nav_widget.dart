import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../../theme/app_theme.dart';

class QuestionNavWidget extends StatelessWidget {
  final int totalQuestions;
  final int currentQuestion;
  final Map<int, int> answers;
  final ValueChanged<int> onNavigate;
  final ThemeData theme;

  const QuestionNavWidget({
    super.key,
    required this.totalQuestions,
    required this.currentQuestion,
    required this.answers,
    required this.onNavigate,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 5.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: totalQuestions,
        separatorBuilder: (_, __) => SizedBox(width: 2.w),
        itemBuilder: (context, index) {
          final isCurrent = currentQuestion == index;
          final isAnswered = answers.containsKey(index);
          Color bgColor;
          Color textColor;
          if (isCurrent) {
            bgColor = theme.colorScheme.primary;
            textColor = Colors.white;
          } else if (isAnswered) {
            bgColor = AppTheme.successColor.withValues(alpha: 0.15);
            textColor = AppTheme.successColor;
          } else {
            bgColor = theme.colorScheme.surface;
            textColor = theme.colorScheme.onSurfaceVariant;
          }
          return GestureDetector(
            onTap: () => onNavigate(index),
            child: Container(
              width: 9.w,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isCurrent
                      ? theme.colorScheme.primary
                      : isAnswered
                      ? AppTheme.successColor.withValues(alpha: 0.4)
                      : theme.colorScheme.outline,
                ),
              ),
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
