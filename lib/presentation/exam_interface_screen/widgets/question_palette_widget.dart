import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class QuestionPaletteWidget extends StatelessWidget {
  final List<Map<String, dynamic>> questions;
  final int currentIndex;
  final Function(int) onQuestionTap;
  final int answeredCount;
  final int markedCount;

  const QuestionPaletteWidget({
    super.key,
    required this.questions,
    required this.currentIndex,
    required this.onQuestionTap,
    required this.answeredCount,
    required this.markedCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unansweredCount = questions.length - answeredCount;

    return Container(
      constraints: BoxConstraints(maxHeight: 65.h),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.only(top: 1.h),
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Question Palette',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                CustomIconWidget(
                  iconName: 'close',
                  color: theme.colorScheme.onSurfaceVariant,
                  size: 22,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              children: [
                _LegendItem(
                  color: const Color(0xFF059669),
                  label: 'Answered ($answeredCount)',
                ),
                SizedBox(width: 3.w),
                _LegendItem(
                  color: theme.colorScheme.outline,
                  label: 'Unanswered ($unansweredCount)',
                ),
                SizedBox(width: 3.w),
                _LegendItem(
                  color: const Color(0xFFD97706),
                  label: 'Marked ($markedCount)',
                ),
              ],
            ),
          ),
          SizedBox(height: 1.5.h),
          Flexible(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 2.w,
                mainAxisSpacing: 1.5.h,
                childAspectRatio: 1,
              ),
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index];
                final isAnswered = q['selectedAnswer'] != null;
                final isMarked = q['markedForReview'] as bool;
                final isCurrent = index == currentIndex;

                Color bgColor;
                Color borderColor;
                Color textColor;

                if (isCurrent) {
                  bgColor = theme.colorScheme.primary;
                  borderColor = theme.colorScheme.primary;
                  textColor = Colors.white;
                } else if (isMarked) {
                  bgColor = const Color(0xFFD97706).withValues(alpha: 0.15);
                  borderColor = const Color(0xFFD97706);
                  textColor = const Color(0xFFD97706);
                } else if (isAnswered) {
                  bgColor = const Color(0xFF059669).withValues(alpha: 0.15);
                  borderColor = const Color(0xFF059669);
                  textColor = const Color(0xFF059669);
                } else {
                  bgColor = theme.colorScheme.surface;
                  borderColor = theme.colorScheme.outline;
                  textColor = theme.colorScheme.onSurface;
                }

                return GestureDetector(
                  onTap: () => onQuestionTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor, width: 1.5),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: textColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: color, width: 1.5),
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
