import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/available_exam_card_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/recent_result_card_widget.dart';
import './widgets/section_header_widget.dart';

class StudentDashboardInitialPage extends StatefulWidget {
  const StudentDashboardInitialPage({super.key});

  @override
  State<StudentDashboardInitialPage> createState() =>
      _StudentDashboardInitialPageState();
}

class _StudentDashboardInitialPageState
    extends State<StudentDashboardInitialPage> {
  bool _isRefreshing = false;

  final List<Map<String, dynamic>> _availableExams = [
    {
      "id": 1,
      "subject": "Advanced Mathematics",
      "duration": "90 min",
      "deadline": "03/05/2026",
      "difficulty": "Hard",
      "difficultyColor": AppTheme.errorLight,
      "icon": "calculate",
      "totalQuestions": 50,
      "passingScore": 70,
    },
    {
      "id": 2,
      "subject": "Introduction to Physics",
      "duration": "60 min",
      "deadline": "03/08/2026",
      "difficulty": "Medium",
      "difficultyColor": AppTheme.warningColor,
      "icon": "science",
      "totalQuestions": 40,
      "passingScore": 65,
    },
    {
      "id": 3,
      "subject": "English Literature",
      "duration": "45 min",
      "deadline": "03/10/2026",
      "difficulty": "Easy",
      "difficultyColor": AppTheme.successColor,
      "icon": "menu_book",
      "totalQuestions": 30,
      "passingScore": 60,
    },
    {
      "id": 4,
      "subject": "Computer Science Fundamentals",
      "duration": "75 min",
      "deadline": "03/12/2026",
      "difficulty": "Medium",
      "difficultyColor": AppTheme.warningColor,
      "icon": "computer",
      "totalQuestions": 45,
      "passingScore": 70,
    },
  ];

  final List<Map<String, dynamic>> _recentResults = [
    {
      "id": 1,
      "subject": "Data Structures",
      "score": 88,
      "totalScore": 100,
      "percentage": 88.0,
      "status": "Pass",
      "date": "02/20/2026",
      "grade": "A",
      "trend": "up",
    },
    {
      "id": 2,
      "subject": "Organic Chemistry",
      "score": 62,
      "totalScore": 100,
      "percentage": 62.0,
      "status": "Pass",
      "date": "02/15/2026",
      "grade": "C",
      "trend": "down",
    },
    {
      "id": 3,
      "subject": "World History",
      "score": 95,
      "totalScore": 100,
      "percentage": 95.0,
      "status": "Pass",
      "date": "02/10/2026",
      "grade": "A+",
      "trend": "up",
    },
  ];

  Future<void> _onRefresh() async {
    HapticFeedback.mediumImpact();
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isRefreshing = false);
  }

  void _navigateToExam(Map<String, dynamic> exam) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/exam-interface-screen', arguments: exam);
  }

  void _showExamContextMenu(BuildContext ctx, Map<String, dynamic> exam) {
    showModalBottomSheet(
      context: ctx,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => _ExamQuickActionsSheet(exam: exam),
    );
  }

  void _showResultContextMenu(BuildContext ctx, Map<String, dynamic> result) {
    showModalBottomSheet(
      context: ctx,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => _ResultActionsSheet(result: result),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            color: theme.colorScheme.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: GreetingHeaderWidget(
                    studentName: "Alex Johnson",
                    onNotificationTap: () {},
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 2.h)),
                SliverToBoxAdapter(
                  child: SectionHeaderWidget(
                    title: "Available Exams",
                    actionLabel: "See All",
                    onActionTap: () {},
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 1.h)),
                _availableExams.isEmpty
                    ? SliverToBoxAdapter(child: _buildEmptyExams(theme))
                    : SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final exam = _availableExams[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 1.5.h),
                            child: AvailableExamCardWidget(
                              exam: exam,
                              onTap: () => _navigateToExam(exam),
                              onLongPress: () =>
                                  _showExamContextMenu(context, exam),
                            ),
                          );
                        }, childCount: _availableExams.length),
                      ),
                SliverToBoxAdapter(child: SizedBox(height: 2.h)),
                SliverToBoxAdapter(
                  child: SectionHeaderWidget(
                    title: "Recent Results",
                    actionLabel: "View All",
                    onActionTap: () {},
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 1.h)),
                _recentResults.isEmpty
                    ? SliverToBoxAdapter(child: _buildEmptyResults(theme))
                    : SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final result = _recentResults[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 1.5.h),
                            child: RecentResultCardWidget(
                              result: result,
                              onLongPress: () =>
                                  _showResultContextMenu(context, result),
                            ),
                          );
                        }, childCount: _recentResults.length),
                      ),
                SliverToBoxAdapter(child: SizedBox(height: 2.h)),
                SliverToBoxAdapter(child: _buildPracticeModeButton(theme)),
                SliverToBoxAdapter(child: SizedBox(height: 3.h)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyExams(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      alignment: Alignment.center,
      child: Column(
        children: [
          CustomIconWidget(
            iconName: 'assignment_outlined',
            color: theme.colorScheme.onSurfaceVariant,
            size: 48,
          ),
          SizedBox(height: 1.5.h),
          Text(
            "No exams available",
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            "Check back later for upcoming exams",
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyResults(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      alignment: Alignment.center,
      child: Column(
        children: [
          CustomIconWidget(
            iconName: 'bar_chart_outlined',
            color: theme.colorScheme.onSurfaceVariant,
            size: 48,
          ),
          SizedBox(height: 1.5.h),
          Text(
            "No results yet",
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            "Complete an exam to see your results here",
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeModeButton(ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: CustomIconWidget(
          iconName: 'play_circle_outline',
          color: theme.colorScheme.onPrimary,
          size: 20,
        ),
        label: const Text("Practice Mode"),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 1.8.h),
        ),
      ),
    );
  }
}

class _ExamQuickActionsSheet extends StatelessWidget {
  final Map<String, dynamic> exam;

  const _ExamQuickActionsSheet({required this.exam});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exam["subject"] as String,
            style: theme.textTheme.titleMedium,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 1.h),
          const Divider(),
          _ActionTile(
            iconName: 'preview',
            label: 'Preview Exam',
            onTap: () => Navigator.pop(context),
          ),
          _ActionTile(
            iconName: 'alarm_add',
            label: 'Schedule Reminder',
            onTap: () => Navigator.pop(context),
          ),
          _ActionTile(
            iconName: 'share',
            label: 'Share',
            onTap: () => Navigator.pop(context),
          ),
          SizedBox(height: 1.h),
        ],
      ),
    );
  }
}

class _ResultActionsSheet extends StatelessWidget {
  final Map<String, dynamic> result;

  const _ResultActionsSheet({required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            result["subject"] as String,
            style: theme.textTheme.titleMedium,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 1.h),
          const Divider(),
          _ActionTile(
            iconName: 'picture_as_pdf',
            label: 'Download Certificate',
            onTap: () => Navigator.pop(context),
          ),
          _ActionTile(
            iconName: 'share',
            label: 'Share Result',
            onTap: () => Navigator.pop(context),
          ),
          SizedBox(height: 1.h),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String iconName;
  final String label;
  final VoidCallback onTap;

  const _ActionTile({
    required this.iconName,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CustomIconWidget(
        iconName: iconName,
        color: theme.colorScheme.primary,
        size: 22,
      ),
      title: Text(label, style: theme.textTheme.bodyMedium),
      onTap: onTap,
    );
  }
}
