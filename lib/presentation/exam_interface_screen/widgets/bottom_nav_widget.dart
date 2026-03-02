import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class BottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const BottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.totalQuestions,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFirst = currentIndex == 0;
    final isLast = currentIndex == totalQuestions - 1;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 6.h,
              child: OutlinedButton.icon(
                onPressed: isFirst ? null : onPrevious,
                icon: CustomIconWidget(
                  iconName: 'arrow_back_ios',
                  color: isFirst
                      ? theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.4,
                        )
                      : theme.colorScheme.primary,
                  size: 16,
                ),
                label: Text(
                  'Previous',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: isFirst
                        ? theme.colorScheme.onSurfaceVariant.withValues(
                            alpha: 0.4,
                          )
                        : theme.colorScheme.primary,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isFirst
                        ? theme.colorScheme.outline.withValues(alpha: 0.4)
                        : theme.colorScheme.primary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.8.h),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${currentIndex + 1}/$totalQuestions',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: SizedBox(
              height: 6.h,
              child: ElevatedButton.icon(
                onPressed: isLast ? null : onNext,
                icon: Text(
                  'Next',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: isLast
                        ? Colors.white.withValues(alpha: 0.5)
                        : Colors.white,
                  ),
                ),
                label: CustomIconWidget(
                  iconName: 'arrow_forward_ios',
                  color: isLast
                      ? Colors.white.withValues(alpha: 0.5)
                      : Colors.white,
                  size: 16,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isLast
                      ? theme.colorScheme.primary.withValues(alpha: 0.4)
                      : theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
