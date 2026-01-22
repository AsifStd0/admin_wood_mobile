import 'package:shared_preferences/shared_preferences.dart';

/// Storage service for managing local data persistence
class StorageService {
  static StorageService? _instance;
  SharedPreferences? _prefs;

  StorageService._();

  static StorageService get instance {
    _instance ??= StorageService._();
    return _instance!;
  }

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Auth Tokens
  Future<void> saveAuthToken(String token) async {
    await _prefs?.setString('auth_token', token);
  }

  String? getAuthToken() {
    return _prefs?.getString('auth_token');
  }

  Future<void> saveRefreshToken(String token) async {
    await _prefs?.setString('refresh_token', token);
  }

  String? getRefreshToken() {
    return _prefs?.getString('refresh_token');
  }

  Future<void> clearAuthTokens() async {
    await _prefs?.remove('auth_token');
    await _prefs?.remove('refresh_token');
  }

  // User Data
  Future<void> saveUserData(String userData) async {
    await _prefs?.setString('user_data', userData);
  }

  String? getUserData() {
    return _prefs?.getString('user_data');
  }

  Future<void> clearUserData() async {
    await _prefs?.remove('user_data');
  }

  // Generic methods
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  Future<void> setDouble(String key, double value) async {
    await _prefs?.setDouble(key, value);
  }

  double? getDouble(String key) {
    return _prefs?.getDouble(key);
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  Future<void> clear() async {
    await _prefs?.clear();
  }

  bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }
}
