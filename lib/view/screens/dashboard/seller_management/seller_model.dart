// Seller Model - Using UserModel from data/models/user_model.dart
// This file provides a compatibility layer for the existing UI

import 'package:wood_service_admin/data/models/user_model.dart';

/// Seller class - wraps UserModel for backward compatibility
class Seller {
  final UserModel userModel;

  Seller(this.userModel);

  // Getters that map to UserModel properties
  String get id => userModel.id;
  String get name => userModel.name;
  String get email => userModel.email;
  String get phone => userModel.phone;
  String get businessName => userModel.businessName ?? '';
  String get businessAddress => userModel.businessAddress ?? '';
  String get businessDescription => userModel.businessDescription ?? '';
  String get shopName => userModel.shopName ?? '';
  String get taxId => userModel.iban ?? '';
  String? get shopLogo => userModel.shopLogo;
  String? get shopBanner => userModel.shopBanner;
  String? get profileImage => userModel.profileImage;

  List<String> get documents {
    final docs = <String>[];
    if (userModel.businessLicense != null) docs.add(userModel.businessLicense!);
    if (userModel.taxCertificate != null) docs.add(userModel.taxCertificate!);
    if (userModel.identityProof != null) docs.add(userModel.identityProof!);
    return docs;
  }

  // Status based on API: verified or unverified
  String get status {
    if (userModel.isVerified) return 'verified';
    return 'unverified';
  }

  bool get isVerified => userModel.isVerified;
  bool get isActive => userModel.isActive;

  DateTime get registrationDate => userModel.createdAt;
  int get warningCount => 0; // Not available in API
  double get rating => 0.0; // Not available in API
  int get totalOrders => 0; // Not available in API
  double get totalRevenue => 0.0; // Not available in API

  // Factory constructor from UserModel
  factory Seller.fromUserModel(UserModel user) => Seller(user);
}

/// Warning class - placeholder for future implementation
class Warning {
  final String id;
  final String sellerId;
  final String reason;
  final DateTime date;
  final String issuedBy;
  final String severity; // 'low', 'medium', 'high'

  Warning({
    required this.id,
    required this.sellerId,
    required this.reason,
    required this.date,
    required this.issuedBy,
    required this.severity,
  });
}
