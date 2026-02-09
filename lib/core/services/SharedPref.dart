import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Auth Token
  static Future<void> saveToken(String token) async {
    await _prefs?.setString('auth_token', token);
  }

  static String? getToken() {
    return _prefs?.getString('auth_token');
  }

  static Future<void> removeToken() async {
    await _prefs?.remove('auth_token');
  }

  // Refresh Token
  static Future<void> saveRefreshToken(String refreshToken) async {
    await _prefs?.setString('refresh_token', refreshToken);
  }

  static String? getRefreshToken() {
    return _prefs?.getString('refresh_token');
  }

  static Future<void> removeRefreshToken() async {
    await _prefs?.remove('refresh_token');
  }

  // Admin/User Data
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs?.setString('user_data', jsonEncode(userData));
  }

  static Map<String, dynamic>? getUserData() {
    final data = _prefs?.getString('user_data');
    if (data != null && data.isNotEmpty) {
      try {
        return jsonDecode(data) as Map<String, dynamic>;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  static Future<void> removeUserData() async {
    await _prefs?.remove('user_data');
  }

  // Login Status
  static Future<void> setLoggedIn(bool isLoggedIn) async {
    await _prefs?.setBool('is_logged_in', isLoggedIn);
  }

  static bool isLoggedIn() {
    return _prefs?.getBool('is_logged_in') ?? false;
  }

  // Generic methods
  static Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  static String? getString(String key) {
    return _prefs?.getString(key);
  }

  static Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  static bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  static Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  static int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  static Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  static Future<void> clear() async {
    await _prefs?.clear();
  }

  // Clear all auth data
  static Future<void> clearAuthData() async {
    await removeToken();
    await removeRefreshToken();
    await removeUserData();
    await setLoggedIn(false);
  }
}
