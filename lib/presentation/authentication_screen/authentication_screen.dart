import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import './widgets/login_form_widget.dart';
import './widgets/role_selector_widget.dart';
import './widgets/trust_badges_widget.dart';

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen>
    with SingleTickerProviderStateMixin {
  int _selectedRole = 0; // 0=Student, 1=Instructor, 2=Admin
  bool _isLoading = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Mock credentials
  final List<Map<String, dynamic>> _mockCredentials = [
    {
      'role': 'Student',
      'email': 'student@examapp.com',
      'password': 'Student@123',
    },
    {
      'role': 'Instructor',
      'email': 'instructor@examapp.com',
      'password': 'Instructor@123',
    },
    {'role': 'Admin', 'email': 'admin@examapp.com', 'password': 'Admin@123'},
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(milliseconds: 1200));

    final cred = _mockCredentials[_selectedRole];
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email == cred['email'] && password == cred['password']) {
      HapticFeedback.mediumImpact();
      setState(() => _isLoading = false);
      final routes = [
        '/student-dashboard',
        '/exam-interface-screen',
        '/student-dashboard',
      ];
      if (mounted) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushNamed(routes[_selectedRole]);
      }
    } else {
      setState(() => _isLoading = false);
      if (mounted) {
        _showErrorDialog(cred);
      }
    }
  }

  void _showErrorDialog(Map<String, dynamic> cred) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Invalid Credentials',
          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Wrong email or password.\n\nMock credentials for ${cred['role']}:\nEmail: ${cred['email']}\nPassword: ${cred['password']}',
          style: GoogleFonts.inter(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 2.h),
                  _AppLogoWidget(theme: theme),
                  SizedBox(height: 2.h),
                  TrustBadgesWidget(theme: theme),
                  SizedBox(height: 3.h),
                  RoleSelectorWidget(
                    selectedRole: _selectedRole,
                    onRoleChanged: (index) {
                      setState(() {
                        _selectedRole = index;
                        _emailController.clear();
                        _passwordController.clear();
                      });
                    },
                    theme: theme,
                  ),
                  SizedBox(height: 3.h),
                  LoginFormWidget(
                    emailController: _emailController,
                    passwordController: _passwordController,
                    isLoading: _isLoading,
                    selectedRole: _selectedRole,
                    onLogin: _handleLogin,
                    theme: theme,
                  ),
                  SizedBox(height: 2.h),
                  _RegisterLink(theme: theme),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppLogoWidget extends StatelessWidget {
  final ThemeData theme;
  const _AppLogoWidget({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 18.w,
          height: 18.w,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withValues(alpha: 0.3),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: 'school',
              color: Colors.white,
              size: 32,
            ),
          ),
        ),
        SizedBox(height: 1.5.h),
        Text(
          'ExamPro',
          style: GoogleFonts.inter(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          'Secure Online Examination Platform',
          style: GoogleFonts.inter(
            fontSize: 11.sp,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _RegisterLink extends StatelessWidget {
  final ThemeData theme;
  const _RegisterLink({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "New student? ",
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            'Register here',
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
