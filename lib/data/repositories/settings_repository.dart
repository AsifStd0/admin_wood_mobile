import 'package:wood_service_admin/data/models/settings_model.dart';

/// Settings Repository
/// Handles all settings-related data operations
class SettingsRepository {
  // TODO: Uncomment when backend is ready
  // final DashboardService _dashboardService = locator<DashboardService>();

  /// Get current settings
  /// TODO: Replace with actual API call when backend is ready
  Future<SettingsModel> getSettings() async {
    // Dummy data for now
    await Future.delayed(const Duration(milliseconds: 500));
    return SettingsModel(
      platformName: 'Wood Service Marketplace',
      platformDescription: 'Premium wood products marketplace',
      adminEmail: 'admin@woodservice.com',
      supportEmail: 'support@woodservice.com',
      supportPhone: '+1-555-0123',
      passwordLastChanged: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  /// Update settings
  /// TODO: Replace with actual API call when backend is ready
  Future<bool> updateSettings(SettingsModel settings) async {
    // Dummy implementation for now
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  /// Change password
  /// TODO: Replace with actual API call when backend is ready
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    // Dummy implementation for now
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}
