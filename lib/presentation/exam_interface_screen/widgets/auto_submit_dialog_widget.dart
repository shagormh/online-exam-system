import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AutoSubmitDialogWidget extends StatelessWidget {
  final VoidCallback onConfirm;
  final bool isAutoSubmit;
  final int? answeredCount;
  final int? totalCount;

  const AutoSubmitDialogWidget({
    super.key,
    required this.onConfirm,
    required this.isAutoSubmit,
    this.answeredCount,
    this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: theme.dialogBackgroundColor,
      contentPadding: EdgeInsets.all(5.w),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: isAutoSubmit
                  ? const Color(0xFFDC2626).withValues(alpha: 0.1)
                  : theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: CustomIconWidget(
              iconName: isAutoSubmit ? 'timer_off' : 'send',
              color: isAutoSubmit
                  ? const Color(0xFFDC2626)
                  : theme.colorScheme.primary,
              size: 32,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            isAutoSubmit ? 'Time\'s Up!' : 'Submit Exam?',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Text(
            isAutoSubmit
                ? 'Your exam time has expired. Your answers will be submitted automatically.'
                : answeredCount != null && totalCount != null
                ? 'You have answered $answeredCount out of $totalCount questions. Are you sure you want to submit?'
                : 'Are you sure you want to submit your exam?',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          if (!isAutoSubmit &&
              answeredCount != null &&
              totalCount != null &&
              answeredCount! < totalCount!) ...[
            SizedBox(height: 1.5.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: const Color(0xFFD97706).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFD97706).withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'warning_amber',
                    color: const Color(0xFFD97706),
                    size: 18,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      '${totalCount! - answeredCount!} questions unanswered',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFFD97706),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          SizedBox(height: 3.h),
          SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: isAutoSubmit
                    ? const Color(0xFFDC2626)
                    : theme.colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                isAutoSubmit ? 'OK, Submit Now' : 'Yes, Submit',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          if (!isAutoSubmit) ...[
            SizedBox(height: 1.5.h),
            SizedBox(
              width: double.infinity,
              height: 6.h,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Continue Exam',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
