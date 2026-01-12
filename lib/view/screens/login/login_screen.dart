import 'package:flutter/material.dart';
import 'package:wood_service_admin/admin_new/advance_dahboard.dart';
import 'package:wood_service_admin/admin_new/dashboard_home.dart';
import 'package:wood_service_admin/core/theme/app_color.dart';
import 'package:wood_service_admin/view/screens/dashboard/dashboard_screen.dart';
import 'package:wood_service_admin/view/screens/login/forgot.dart';
import 'package:wood_service_admin/view/widgets/custom_button.dart';
import 'package:wood_service_admin/view/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/theme/app_color.dart';
import 'package:wood_service_admin/view/widgets/custom_button.dart';
import 'package:wood_service_admin/view/widgets/custom_textfield.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo & Title
                      _buildHeader(),
                      const SizedBox(height: 32),

                      // Login Form
                      _buildLoginForm(),
                      const SizedBox(height: 20),

                      // Remember Me & Forgot Password
                      _buildOptionsRow(),
                      const SizedBox(height: 24),

                      // Login Button
                      CustomButtonUtils.login(
                        width: double.infinity,
                        backgroundColor: AppColors.bluePrimary,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) {
                                return AdminDashboardScreen();
                              },
                            ),
                          );
                          // if (_formKey.currentState!.validate()) {
                          //   // Navigate to dashboard
                          // }
                        },
                        title: 'Sign In',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Logo Circle
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.bluePrimary,
                AppColors.bluePrimary.withOpacity(0.7),
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.admin_panel_settings_rounded,
            size: 32,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Welcome Back',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Admin Portal Access',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Email Field
          CustomTextFormField(
            controller: _emailController,
            textInputType: TextInputType.emailAddress,
            hintText: 'Email Address',
            prefixIcon: Icon(Icons.email_outlined, color: Colors.grey[600]),
            // border: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(12),
            //   borderSide: BorderSide(color: Colors.grey[300]!),
            // ),
          ),
          const SizedBox(height: 16),

          // Password Field
          CustomTextFormField(
            controller: _passwordController,
            obscureText: true,
            hintText: 'Password',
            prefixIcon: Icon(Icons.lock_outlined, color: Colors.grey[600]),
            // border: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(12),
            //   borderSide: BorderSide(color: Colors.grey[300]!),
            // ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Forgot Password
        TextButton(
          onPressed: () {
            // Navigate to forgot password
          },
          child: Text(
            'Forgot Password?',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.bluePrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
