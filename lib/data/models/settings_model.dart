/// Settings Model
class SettingsModel {
  final String platformName;
  final String platformDescription;
  final String adminEmail;
  final String supportEmail;
  final String supportPhone;
  final DateTime? passwordLastChanged;

  SettingsModel({
    required this.platformName,
    required this.platformDescription,
    required this.adminEmail,
    required this.supportEmail,
    required this.supportPhone,
    this.passwordLastChanged,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      platformName: json['platformName'] ?? '',
      platformDescription: json['platformDescription'] ?? '',
      adminEmail: json['adminEmail'] ?? '',
      supportEmail: json['supportEmail'] ?? '',
      supportPhone: json['supportPhone'] ?? '',
      passwordLastChanged: json['passwordLastChanged'] != null
          ? DateTime.parse(json['passwordLastChanged'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'platformName': platformName,
      'platformDescription': platformDescription,
      'adminEmail': adminEmail,
      'supportEmail': supportEmail,
      'supportPhone': supportPhone,
      'passwordLastChanged': passwordLastChanged?.toIso8601String(),
    };
  }

  SettingsModel copyWith({
    String? platformName,
    String? platformDescription,
    String? adminEmail,
    String? supportEmail,
    String? supportPhone,
    DateTime? passwordLastChanged,
  }) {
    return SettingsModel(
      platformName: platformName ?? this.platformName,
      platformDescription: platformDescription ?? this.platformDescription,
      adminEmail: adminEmail ?? this.adminEmail,
      supportEmail: supportEmail ?? this.supportEmail,
      supportPhone: supportPhone ?? this.supportPhone,
      passwordLastChanged: passwordLastChanged ?? this.passwordLastChanged,
    );
  }
}
