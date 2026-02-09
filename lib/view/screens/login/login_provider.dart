import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/routes/app_routes.dart';
import 'package:wood_service_admin/core/services/auth_service.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';

/// Login Provider for state management
class LoginProvider extends ChangeNotifier {
  final AuthService _authService = locator<AuthService>();

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;
  String? _successMessage;
  bool _obscurePassword = true;
  AdminModel? _currentAdmin;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get obscurePassword => _obscurePassword;
  bool get isLoading => _loadingState == LoadingState.loading;
  AdminModel? get currentAdmin => _currentAdmin;

  /// Initialize - Check if already logged in
  Future<void> init() async {
    if (_authService.isLoggedIn()) {
      _currentAdmin = _authService.getCurrentAdmin();
      // Navigate to dashboard if already logged in
      Get.offAllNamed(AppRoutes.dashboard);
    }
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Clear success message
  void clearSuccess() {
    _successMessage = null;
    notifyListeners();
  }

  /// Login with email and password
  Future<bool> login() async {
    // Check if form is initialized
    if (formKey.currentState == null) {
      _errorMessage = 'Form not initialized';
      notifyListeners();
      return false;
    }

    if (!formKey.currentState!.validate()) {
      return false;
    }

    _loadingState = LoadingState.loading;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final response = await _authService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (response.success && response.token != null) {
        _loadingState = LoadingState.success;
        _successMessage = 'Login successful';
        _currentAdmin = response.admin;

        // Navigate to dashboard
        Get.offAllNamed(AppRoutes.dashboard);

        notifyListeners();
        return true;
      } else {
        _loadingState = LoadingState.error;
        _errorMessage = response.message ?? 'Login failed';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.toString().contains('SocketException')
          ? 'Network error. Please check your connection'
          : 'Login failed. Please try again';
      notifyListeners();
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    await _authService.logout();
    _currentAdmin = null;
    _loadingState = LoadingState.initial;
    _errorMessage = null;
    _successMessage = null;
    emailController.clear();
    passwordController.clear();
    notifyListeners();
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _authService.isLoggedIn();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
