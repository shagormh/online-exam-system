import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class TrustBadgesWidget extends StatelessWidget {
  final ThemeData theme;
  const TrustBadgesWidget({super.key, required this.theme});

  static const List<Map<String, dynamic>> _badges = [
    {'icon': 'verified_user', 'label': 'SSL Secured'},
    {'icon': 'security', 'label': 'Encrypted'},
    {'icon': 'school', 'label': 'Edu Certified'},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _badges.map((badge) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: badge['icon'] as String,
                color: theme.colorScheme.tertiary,
                size: 14,
              ),
              SizedBox(width: 1.w),
              Text(
                badge['label'] as String,
                style: GoogleFonts.inter(
                  fontSize: 9.sp,
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
