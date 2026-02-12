// Buyer Model - Using UserModel from data/models/user_model.dart
// This file provides a compatibility layer for the existing UI

import 'package:wood_service_admin/data/models/user_model.dart';

/// Buyer class - wraps UserModel for backward compatibility with existing UI
class Buyer {
  final UserModel userModel;

  Buyer(this.userModel);

  // Getters that map to User model properties
  String get id => userModel.id;
  String get name => userModel.name;
  String get email => userModel.email;
  String get phone => userModel.phone;
  String get type => 'Buyer'; // Always buyer
  String get avatar => userModel.profileImage ?? '';
  bool get isBlocked => !userModel.isActive;
  bool get isActive => userModel.isActive;
  bool get isVerified => userModel.isVerified;
  DateTime get joinDate => userModel.createdAt;

  // Additional getters from UserModel
  String? get businessName => userModel.businessName;
  String? get businessAddress => userModel.businessAddress;
  String? get businessDescription => userModel.businessDescription;
  Map<String, dynamic>? get address => userModel.address;

  // Get formatted address string
  String get formattedAddress {
    if (businessAddress != null && businessAddress!.isNotEmpty) {
      return businessAddress!;
    }
    if (address != null) {
      final addr = address!;
      final parts = <String>[];
      if (addr['street'] != null) parts.add(addr['street']);
      if (addr['city'] != null) parts.add(addr['city']);
      if (addr['state'] != null) parts.add(addr['state']);
      if (addr['zipCode'] != null) parts.add(addr['zipCode']);
      if (addr['country'] != null) parts.add(addr['country']);
      return parts.join(', ');
    }
    return 'No address provided';
  }

  // Factory constructor from UserModel
  factory Buyer.fromUserModel(UserModel user) => Buyer(user);
}
