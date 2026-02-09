import 'dart:developer';

import 'package:wood_service_admin/core/constants/app_endpoints.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/SharedPref.dart';
import 'package:wood_service_admin/core/services/api_service.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';

/// Authentication Service
class AuthService {
  final ApiService _apiService = locator<ApiService>();

  /// Login with email and password
  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        AppEndpoints.login,
        data: {'email': email, 'password': password, 'role': 'admin'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check if response.data is not null
        if (response.data == null) {
          return LoginResponse(
            success: false,
            message: 'Invalid response from server',
          );
        }

        final loginResponse = LoginResponse.fromJson(response.data);
        log("Login Response: ${loginResponse.toJson()}");

        if (loginResponse.success && loginResponse.token != null) {
          // Save tokens and admin data using SharedPrefService
          await _saveAuthData(
            loginResponse.token!,
            loginResponse.refreshToken,
            loginResponse.admin,
          );
        }

        return loginResponse;
      } else {
        final errorMessage = response.data != null && response.data is Map
            ? (response.data as Map)['message'] ?? 'Login failed'
            : 'Login failed';
        return LoginResponse(success: false, message: errorMessage);
      }
    } catch (e) {
      log("Login Error: $e");
      return LoginResponse(
        success: false,
        message: e.toString().contains('SocketException')
            ? 'Network error. Please check your connection'
            : 'Login failed. Please try again',
      );
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      // Call logout API if needed
      await _apiService.post(AppEndpoints.logout);
    } catch (e) {
      // Continue with logout even if API call fails
    } finally {
      // Clear local storage
      await _clearAuthData();
    }
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    final token = SharedPrefService.getToken();
    final isLoggedIn = SharedPrefService.isLoggedIn();
    return token != null && token.isNotEmpty && isLoggedIn;
  }

  /// Get current admin user
  AdminModel? getCurrentAdmin() {
    final userData = SharedPrefService.getUserData();
    if (userData != null && userData.isNotEmpty) {
      try {
        return AdminModel.fromJson(userData);
      } catch (e) {
        log("Error parsing admin data: $e");
        return null;
      }
    }
    return null;
  }

  /// Get auth token
  String? getAuthToken() {
    return SharedPrefService.getToken();
  }

  /// Refresh token
  Future<bool> refreshToken() async {
    try {
      final refreshToken = SharedPrefService.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        return false;
      }

      final response = await _apiService.post(
        AppEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data != null && data is Map) {
          final newToken = data['token'] ?? data['accessToken'];
          if (newToken != null) {
            await SharedPrefService.saveToken(newToken);
            return true;
          }
        }
      }
      return false;
    } catch (e) {
      log("Refresh token error: $e");
      return false;
    }
  }

  /// Save authentication data using SharedPrefService
  Future<void> _saveAuthData(
    String token,
    String? refreshToken,
    AdminModel? admin,
  ) async {
    // Save token
    await SharedPrefService.saveToken(token);

    // Save refresh token if available
    if (refreshToken != null) {
      await SharedPrefService.saveRefreshToken(refreshToken);
    }

    // Save admin/user data
    if (admin != null) {
      await SharedPrefService.saveUserData(admin.toJson());
    }

    // Set logged in status
    await SharedPrefService.setLoggedIn(true);

    log("Auth data saved successfully");
  }

  /// Clear authentication data
  Future<void> _clearAuthData() async {
    await SharedPrefService.clearAuthData();
    log("Auth data cleared");
  }
}
