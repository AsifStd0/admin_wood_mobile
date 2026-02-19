import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/setting/admin_setting_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class AdminSettingsScreen extends StatefulWidget {
  @override
  _AdminSettingsScreenState createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  // Settings state
  double _commissionRate = 15.0;
  String _selectedCurrency = 'USD';
  String _adminEmail = 'admin@woodservice.com';
  String _supportEmail = 'support@woodservice.com';
  String _platformName = 'Wood Service Marketplace';
  String _platformDescription = 'Premium wood products marketplace';
  String _supportPhone = '+1-555-0123';

  // Theme settings
  bool _darkMode = false;
  String _selectedTheme = 'System';
  String _selectedLanguage = 'English';

  // Categories
  List<String> _categories = [
    'Wood',
    'Tools',
    'Finishes',
    'Hardware',
    'Safety Equipment',
  ];
  String _newCategory = '';

  // Security & Audit
  bool _twoFactorAuth = true;
  bool _emailNotifications = true;
  bool _smsAlerts = false;
  List<LoginActivity> _loginActivities = [
    LoginActivity(
      timestamp: DateTime.now().subtract(Duration(minutes: 5)),
      device: 'iPhone 13',
      location: 'New York, USA',
      ipAddress: '192.168.1.1',
      status: 'Success',
    ),
    LoginActivity(
      timestamp: DateTime.now().subtract(Duration(hours: 2)),
      device: 'MacBook Pro',
      location: 'Chicago, USA',
      ipAddress: '192.168.1.2',
      status: 'Success',
    ),
    LoginActivity(
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      device: 'Android Phone',
      location: 'Unknown',
      ipAddress: '103.45.67.89',
      status: 'Failed',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Admin Settings', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Settings Sections
              _buildGeneralSettings(),
              const SizedBox(height: 24),

              // _buildCommissionSettings(),
              // const SizedBox(height: 24),
              // _buildSecuritySettings(),
              // const SizedBox(height: 24),

              // _buildThemeSettings(),
              // const SizedBox(height: 32),

              // Action Buttons
              _buildActionButtons(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return _buildSettingsSection(
      title: 'General Settings',
      icon: Icons.tune,
      children: [
        _buildSettingItem(
          icon: Icons.business,
          title: 'Platform Name',
          value: _platformName,
          onTap: () => _showTextEditDialog(
            'Platform Name',
            _platformName,
            (value) => setState(() => _platformName = value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.description,
          title: 'Platform Description',
          value: _platformDescription,
          onTap: () => _showTextEditDialog(
            'Platform Description',
            _platformDescription,
            (value) => setState(() => _platformDescription = value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.lock,
          title: 'Change Password',
          value: 'Last changed 30 days ago',
          onTap: () => _showPasswordDialog(),
        ),
        _buildSettingItem(
          icon: Icons.email,
          title: 'Admin Email',
          value: _adminEmail,
          onTap: () => _showTextEditDialog(
            'Admin Email',
            _adminEmail,
            (value) => setState(() => _adminEmail = value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.support_agent,
          title: 'Support Email',
          value: _supportEmail,
          onTap: () => _showTextEditDialog(
            'Support Email',
            _supportEmail,
            (value) => setState(() => _supportEmail = value),
          ),
        ),
        _buildSettingItem(
          icon: Icons.phone,
          title: 'Support Phone',
          value: _supportPhone,
          onTap: () => _showTextEditDialog(
            'Support Phone',
            _supportPhone,
            (value) => setState(() => _supportPhone = value),
          ),
        ),
      ],
    );
  }

  // Widget _buildCommissionSettings() {
  //   return _buildSettingsSection(
  //     title: 'Commission & Payments',
  //     icon: Icons.attach_money,
  //     children: [
  //       _buildSettingItem(
  //         icon: Icons.percent,
  //         title: 'Payment History',
  //         value: 'Transcation History',
  //         onTap: () {
  //           Navigator.of(context).push(
  //             MaterialPageRoute(
  //               builder: (_) {
  //                 return PaymentManagementScreen();
  //               },
  //             ),
  //           );
  //           // PaymentManagementScreen(),
  //         },
  //       ),
  //       _buildSettingItem(
  //         icon: Icons.percent,
  //         title: 'Commission Rate',
  //         value: '${_commissionRate.toStringAsFixed(1)}%',
  //         onTap: () => _showCommissionDialog(),
  //       ),
  //       // _buildSettingItem(
  //       //   icon: Icons.currency_exchange,
  //       //   title: 'Default Currency',
  //       //   value: _selectedCurrency,
  //       //   onTap: () => _showCurrencyDialog(),
  //       // ),
  //       // _buildSettingItem(
  //       //   icon: Icons.payment,
  //       //   title: 'Payment Methods',
  //       //   value: 'Credit Card, PayPal, Bank Transfer',
  //       //   onTap: () => _showPaymentMethodsDialog(),
  //       // ),
  //       // _buildSettingItem(
  //       //   icon: Icons.schedule,
  //       //   title: 'Payout Schedule',
  //       //   value: 'Every 15 days',
  //       //   onTap: _showPayoutScheduleDialog,
  //       // ),
  //     ],
  //   );
  // }

  // Widget _buildSecuritySettings() {
  //   return _buildSettingsSection(
  //     title: 'Security Settings',
  //     icon: Icons.security,
  //     children: [
  //       // _buildSwitchSetting(
  //       //   icon: Icons.two_wheeler,
  //       //   title: 'Two-Factor Authentication',
  //       //   subtitle: 'Require 2FA for all admin logins',
  //       //   value: _twoFactorAuth,
  //       //   onChanged: (value) => setState(() => _twoFactorAuth = value),
  //       // ),
  //       // _buildSwitchSetting(
  //       //   icon: Icons.email,
  //       //   title: 'Email Notifications',
  //       //   subtitle: 'Receive security alerts via email',
  //       //   value: _emailNotifications,
  //       //   onChanged: (value) => setState(() => _emailNotifications = value),
  //       // ),
  //       // _buildSwitchSetting(
  //       //   icon: Icons.sms,
  //       //   title: 'SMS Alerts',
  //       //   subtitle: 'Critical alerts via SMS',
  //       //   value: _smsAlerts,
  //       //   onChanged: (value) => setState(() => _smsAlerts = value),
  //       // ),
  //       // _buildSettingItem(
  //       //   icon: Icons.admin_panel_settings,
  //       //   title: 'Admin Permissions',
  //       //   value: 'Manage access levels',
  //       //   onTap: _showAdminPermissionsDialog,
  //       // ),
  //       _buildSettingItem(
  //         icon: Icons.lock,
  //         title: 'Change Password',
  //         value: 'Last changed 30 days ago',
  //         onTap: () => _showPasswordDialog(),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildThemeSettings() {
  //   return _buildSettingsSection(
  //     title: 'Appearance & Language',
  //     icon: Icons.palette,
  //     children: [
  //       _buildSettingItem(
  //         icon: Icons.language,
  //         title: 'Language',
  //         value: _selectedLanguage,
  //         onTap: () => _showLanguageDialog(),
  //       ),
  //       _buildSettingItem(
  //         icon: Icons.brightness_6,
  //         title: 'Theme',
  //         value: _selectedTheme,
  //         onTap: () => _showThemeDialog(),
  //       ),
  //       _buildSwitchSetting(
  //         icon: Icons.dark_mode,
  //         title: 'Dark Mode',
  //         value: _darkMode,
  //         onChanged: (value) => setState(() => _darkMode = value),
  //       ),
  //     ],
  //   );
  // }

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
            blurRadius: 8,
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
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 20, color: Colors.blue),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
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
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: Colors.grey[600]),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        value,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, size: 20, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchSetting({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
    String? subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: Colors.grey[600]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _resetToDefaults,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: Colors.grey[300]!),
            ),
            child: const Text('Reset to Defaults'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _saveSettings,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: const Text('Save Settings'),
          ),
        ),
      ],
    );
  }

  // Category Methods
  void _addCategory() {
    if (_newCategory.trim().isNotEmpty) {
      setState(() {
        _categories.add(_newCategory.trim());
        _newCategory = '';
      });
      _showSuccessDialog('Category added successfully!');
    }
  }

  void _deleteCategory(String category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Category?'),
        content: Text('Are you sure you want to delete "$category"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _categories.remove(category);
              });
              Navigator.pop(context);
              _showSuccessDialog('Category deleted!');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  // Security & Audit Dialogs
  void _showSecurityWarningsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Security Warnings'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildWarningItem('Failed Login Attempt', 'High', Colors.red),
              _buildWarningItem('Unusual Activity', 'Medium', Colors.orange),
              _buildWarningItem('Password Change', 'Low', Colors.blue),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningItem(String title, String level, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Severity: $level', style: TextStyle(color: color)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDataExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Data'),
        content: const Text('Choose the data you want to export:'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessDialog('Data export started!');
            },
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }

  void _showBackupSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Backup Settings'),
        content: const Text(
          'Configure automatic backup schedules and storage.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // Enhanced Login History Dialog
  void _showLoginHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login Activity'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ..._loginActivities
                  .map((activity) => _buildLoginActivityItem(activity))
                  .toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginActivityItem(LoginActivity activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: activity.status == 'Failed'
            ? Colors.red.withOpacity(0.1)
            : Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            activity.status == 'Failed' ? Icons.error : Icons.check_circle,
            color: activity.status == 'Failed' ? Colors.red : Colors.green,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${activity.device} • ${activity.location}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'IP: ${activity.ipAddress}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  '${_formatTime(activity.timestamp)} • ${activity.status}',
                  style: TextStyle(
                    fontSize: 12,
                    color: activity.status == 'Failed'
                        ? Colors.red
                        : Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    return '${difference.inDays}d ago';
  }

  // Keep all your existing dialog methods...
  void _showTextEditDialog(
    String title,
    String currentValue,
    Function(String) onSave,
  ) {
    TextEditingController controller = TextEditingController(
      text: currentValue,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit $title'),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showCommissionDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Set Commission Rate'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${_commissionRate.toStringAsFixed(1)}%',
                style: TextStyle(fontSize: 24, color: Colors.blue),
              ),
              Slider(
                value: _commissionRate,
                min: 0,
                max: 30,
                divisions: 30,
                onChanged: (value) => setState(() => _commissionRate = value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {});
                Navigator.pop(context);
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCurrencyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Currency'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: ['USD', 'EUR', 'GBP', 'INR']
                .map(
                  (currency) => ListTile(
                    title: Text(currency),
                    trailing: _selectedCurrency == currency
                        ? Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () {
                      setState(() => _selectedCurrency = currency);
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _showPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Current Password'),
              obscureText: true,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'New Password'),
              obscureText: true,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Confirm New Password'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessDialog('Password updated successfully!');
            },
            child: const Text('Update Password'),
          ),
        ],
      ),
    );
  }

  void _showPaymentMethodsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Methods'),
        content: const Text('Configure available payment methods.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPayoutScheduleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payout Schedule'),
        content: const Text('Configure payout frequency and methods.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAdminPermissionsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Admin Permissions'),
        content: const Text('Manage admin roles and permissions.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: ['English', 'Spanish', 'French']
                .map(
                  (language) => ListTile(
                    title: Text(language),
                    trailing: _selectedLanguage == language
                        ? Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () {
                      setState(() => _selectedLanguage = language);
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Theme'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: ['System', 'Light', 'Dark']
                .map(
                  (theme) => ListTile(
                    title: Text(theme),
                    trailing: _selectedTheme == theme
                        ? Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () {
                      setState(() => _selectedTheme = theme);
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  void _saveSettings() {
    _showSuccessDialog('Settings saved successfully!');
  }

  void _resetToDefaults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset to Defaults?'),
        content: const Text('This will reset all settings to default values.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Add reset logic here
              Navigator.pop(context);
              _showSuccessDialog('Settings reset to defaults!');
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
