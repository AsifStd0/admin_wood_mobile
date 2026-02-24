import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/data/models/settings_model.dart';
import 'package:wood_service_admin/data/repositories/settings_repository.dart';

/// Admin Settings ViewModel
class AdminSettingsViewModel extends ChangeNotifier {
  final SettingsRepository _repository = SettingsRepository();

  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;
  SettingsModel? _settings;

  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  SettingsModel? get settings => _settings;
  bool get isLoading => _loadingState == LoadingState.loading;

  /// Load settings
  Future<void> loadSettings() async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _settings = await _repository.getSettings();
      _loadingState = LoadingState.success;
    } catch (e) {
      _errorMessage = 'Failed to load settings: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Update platform name
  Future<bool> updatePlatformName(String value) async {
    if (_settings == null) return false;

    try {
      _settings = _settings!.copyWith(platformName: value);
      final success = await _repository.updateSettings(_settings!);
      if (success) {
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to update platform name: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Update platform description
  Future<bool> updatePlatformDescription(String value) async {
    if (_settings == null) return false;

    try {
      _settings = _settings!.copyWith(platformDescription: value);
      final success = await _repository.updateSettings(_settings!);
      if (success) {
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to update platform description: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Update admin email
  Future<bool> updateAdminEmail(String value) async {
    if (_settings == null) return false;

    try {
      _settings = _settings!.copyWith(adminEmail: value);
      final success = await _repository.updateSettings(_settings!);
      if (success) {
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to update admin email: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Update support email
  Future<bool> updateSupportEmail(String value) async {
    if (_settings == null) return false;

    try {
      _settings = _settings!.copyWith(supportEmail: value);
      final success = await _repository.updateSettings(_settings!);
      if (success) {
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to update support email: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Update support phone
  Future<bool> updateSupportPhone(String value) async {
    if (_settings == null) return false;

    try {
      _settings = _settings!.copyWith(supportPhone: value);
      final success = await _repository.updateSettings(_settings!);
      if (success) {
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to update support phone: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Change password
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final success = await _repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );

      if (success && _settings != null) {
        _settings = _settings!.copyWith(
          passwordLastChanged: DateTime.now(),
        );
        notifyListeners();
      }

      return success;
    } catch (e) {
      _errorMessage = 'Failed to change password: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Save all settings
  Future<bool> saveAllSettings() async {
    if (_settings == null) return false;

    try {
      final success = await _repository.updateSettings(_settings!);
      return success;
    } catch (e) {
      _errorMessage = 'Failed to save settings: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
