import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/view/screens/setting/admin_settings_view_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AdminSettingsViewModel>().loadSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.adminSettings,
        showBackButton: true,
      ),
      backgroundColor: Colors.grey[50],
      body: Consumer<AdminSettingsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.loadingState == LoadingState.loading &&
              viewModel.settings == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.loadingState == LoadingState.error &&
              viewModel.settings == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    viewModel.errorMessage ?? AppStrings.somethingWentWrong,
                    style: TextStyle(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => viewModel.loadSettings(),
                    child: Text(AppStrings.retry),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGeneralSettings(viewModel),
                  const SizedBox(height: 24),
                  _buildActionButtons(viewModel),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGeneralSettings(AdminSettingsViewModel viewModel) {
    final settings = viewModel.settings;
    if (settings == null) return const SizedBox.shrink();

    return _buildSettingsSection(
      title: AppStrings.generalSettings,
      icon: Icons.settings,
      children: [
        _buildSettingItem(
          icon: Icons.business,
          title: AppStrings.platformName,
          value: settings.platformName,
          onTap: () => _showTextEditDialog(
            context,
            viewModel,
            AppStrings.platformName,
            settings.platformName,
            (value) => viewModel.updatePlatformName(value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.description,
          title: AppStrings.platformDescription,
          value: settings.platformDescription,
          onTap: () => _showTextEditDialog(
            context,
            viewModel,
            AppStrings.platformDescription,
            settings.platformDescription,
            (value) => viewModel.updatePlatformDescription(value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.lock,
          title: AppStrings.changePassword,
          value: settings.passwordLastChanged != null
              ? '${AppStrings.lastChanged} ${_getDaysAgo(settings.passwordLastChanged!)} ${AppStrings.daysAgo}'
              : 'Never changed',
          onTap: () => _showPasswordDialog(context, viewModel),
        ),
        _buildSettingItem(
          icon: Icons.email,
          title: AppStrings.adminEmail,
          value: settings.adminEmail,
          onTap: () => _showTextEditDialog(
            context,
            viewModel,
            AppStrings.adminEmail,
            settings.adminEmail,
            (value) => viewModel.updateAdminEmail(value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.support_agent,
          title: AppStrings.supportEmail,
          value: settings.supportEmail,
          onTap: () => _showTextEditDialog(
            context,
            viewModel,
            AppStrings.supportEmail,
            settings.supportEmail,
            (value) => viewModel.updateSupportEmail(value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.phone,
          title: AppStrings.supportPhone,
          value: settings.supportPhone,
          onTap: () => _showTextEditDialog(
            context,
            viewModel,
            AppStrings.supportPhone,
            settings.supportPhone,
            (value) => viewModel.updateSupportPhone(value),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 22, color: Colors.blue),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: Colors.grey[700]),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, size: 24, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(AdminSettingsViewModel viewModel) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => _showResetDialog(context, viewModel),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey[700],
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: Colors.grey[300]!),
            ),
            child: Text(AppStrings.resetToDefaults),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Consumer<AdminSettingsViewModel>(
            builder: (context, vm, child) {
              return ElevatedButton(
                onPressed: vm.isLoading
                    ? null
                    : () => _saveSettings(context, vm),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: vm.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(AppStrings.saveSettings),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showTextEditDialog(
    BuildContext context,
    AdminSettingsViewModel viewModel,
    String title,
    String currentValue,
    Future<bool> Function(String) onSave,
  ) {
    final controller = TextEditingController(text: currentValue);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('${AppStrings.edit} $title'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Enter $title',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Please enter a value'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              Navigator.pop(context);
              _showLoadingDialog(context);

              final success = await onSave(controller.text.trim());

              if (context.mounted) {
                Navigator.pop(context); // Close loading

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? '${title} updated successfully'
                          : viewModel.errorMessage ?? 'Failed to update',
                    ),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(AppStrings.save),
          ),
        ],
      ),
    );
  }

  void _showPasswordDialog(
    BuildContext context,
    AdminSettingsViewModel viewModel,
  ) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(AppStrings.changePassword),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppStrings.currentPassword,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: newPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppStrings.newPassword,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppStrings.confirmNewPassword,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (newPasswordController.text !=
                  confirmPasswordController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('New passwords do not match'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              Navigator.pop(context);
              _showLoadingDialog(context);

              final success = await viewModel.changePassword(
                currentPassword: currentPasswordController.text,
                newPassword: newPasswordController.text,
                confirmPassword: confirmPasswordController.text,
              );

              if (context.mounted) {
                Navigator.pop(context); // Close loading

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? AppStrings.passwordUpdated
                          : viewModel.errorMessage ??
                                'Failed to update password',
                    ),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(AppStrings.updatePassword),
          ),
        ],
      ),
    );
  }

  void _showResetDialog(
    BuildContext context,
    AdminSettingsViewModel viewModel,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(AppStrings.resetConfirmTitle),
        content: Text(AppStrings.resetConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.settingsReset),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(AppStrings.resetToDefaults),
          ),
        ],
      ),
    );
  }

  Future<void> _saveSettings(
    BuildContext context,
    AdminSettingsViewModel viewModel,
  ) async {
    _showLoadingDialog(context);

    final success = await viewModel.saveAllSettings();

    if (context.mounted) {
      Navigator.pop(context); // Close loading

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? AppStrings.settingsSaved
                : viewModel.errorMessage ?? 'Failed to save settings',
          ),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    }
  }

  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
  }

  int _getDaysAgo(DateTime date) {
    return DateTime.now().difference(date).inDays;
  }
}
