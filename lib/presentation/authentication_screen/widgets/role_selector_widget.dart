import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../../theme/app_theme.dart';

class RoleSelectorWidget extends StatelessWidget {
  final int selectedRole;
  final ValueChanged<int> onRoleChanged;
  final ThemeData theme;

  const RoleSelectorWidget({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
    required this.theme,
  });

  static const List<String> _roles = ['Student', 'Instructor', 'Admin'];
  static const List<String> _icons = [
    'school',
    'person_pin',
    'admin_panel_settings',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.surfaceDark : AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppTheme.borderDark : AppTheme.borderLight,
        ),
      ),
      padding: EdgeInsets.all(1.w),
      child: Row(
        children: List.generate(_roles.length, (index) {
          final isSelected = selectedRole == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onRoleChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(vertical: 1.2.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getIcon(index),
                      size: 18,
                      color: isSelected
                          ? Colors.white
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(height: 0.4.h),
                    Text(
                      _roles[index],
                      style: GoogleFonts.inter(
                        fontSize: 10.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? Colors.white
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  IconData _getIcon(int index) {
    switch (index) {
      case 0:
        return Icons.school_rounded;
      case 1:
        return Icons.person_pin_rounded;
      case 2:
        return Icons.admin_panel_settings_rounded;
      default:
        return Icons.person_rounded;
    }
  }
}
