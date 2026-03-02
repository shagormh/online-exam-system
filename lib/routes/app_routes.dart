import 'package:flutter/material.dart';
import '../presentation/authentication_screen/authentication_screen.dart';
import '../presentation/exam_interface_screen/exam_interface_screen.dart';
import '../presentation/student_dashboard/student_dashboard.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String authentication = '/authentication-screen';
  static const String examInterface = '/exam-interface-screen';
  static const String studentDashboard = '/student-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const AuthenticationScreen(),
    authentication: (context) => const AuthenticationScreen(),
    examInterface: (context) => const ExamInterfaceScreen(),
    studentDashboard: (context) => const StudentDashboard(),
    // TODO: Add your other routes here
  };
}
