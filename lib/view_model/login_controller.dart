import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wood_service_admin/core/base/base_controller.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/routes/app_routes.dart';
import 'package:wood_service_admin/core/services/auth_service.dart';

/// Login Controller
class LoginController extends BaseController {
  final AuthService _authService = locator<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final obscurePassword = true.obs;

  @override
  void onInit() {
    super.onInit();
    // Check if already logged in
    checkLoginStatus();
  }

  /// Check if user is already logged in
  void checkLoginStatus() {
    if (_authService.isLoggedIn()) {
      // Navigate to dashboard if already logged in
      Get.offAllNamed(AppRoutes.dashboard);
    }
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Login
  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setLoading(true);
    clearError();
    clearSuccessMessage();

    try {
      final response = await _authService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (response.success) {
        setSuccessMessage(AppStrings.loginSuccess);

        // Navigate to dashboard
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        setError(response.message ?? AppStrings.loginFailed);
        Get.snackbar(
          AppStrings.error,
          response.message ?? AppStrings.loginFailed,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      handleError(e);
      Get.snackbar(
        AppStrings.error,
        error ?? AppStrings.somethingWentWrong,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      setLoading(false);
    }
  }

  /// Navigate to forgot password
  void navigateToForgotPassword() {
    // TODO: Implement forgot password navigation
    Get.snackbar(
      'Info',
      'Forgot password feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
