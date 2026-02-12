/// User Model for User Management
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final List<String> roles;
  final String? profileImage;
  final String? businessName;
  final String? shopName;
  final String? businessDescription;
  final String? businessAddress;
  final String? shopLogo;
  final String? shopBanner;
  final String? iban;
  final String? businessLicense;
  final String? taxCertificate;
  final String? identityProof;
  final bool isVerified;
  final bool isActive;
  final Map<String, dynamic>? address;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.roles,
    this.profileImage,
    this.businessName,
    this.shopName,
    this.businessDescription,
    this.businessAddress,
    this.shopLogo,
    this.shopBanner,
    this.iban,
    this.businessLicense,
    this.taxCertificate,
    this.identityProof,
    required this.isVerified,
    required this.isActive,
    this.address,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
      profileImage: json['profileImage'],
      businessName: json['businessName'],
      shopName: json['shopName'],
      businessDescription: json['businessDescription'],
      businessAddress: json['businessAddress'],
      shopLogo: json['shopLogo'],
      shopBanner: json['shopBanner'],
      iban: json['iban'],
      businessLicense: json['businessLicense'],
      taxCertificate: json['taxCertificate'],
      identityProof: json['identityProof'],
      isVerified: json['isVerified'] ?? false,
      isActive: json['isActive'] ?? true,
      address: json['address'] != null && json['address'] is Map
          ? Map<String, dynamic>.from(json['address'])
          : null,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'roles': roles,
      'profileImage': profileImage,
      'businessName': businessName,
      'shopName': shopName,
      'businessDescription': businessDescription,
      'businessAddress': businessAddress,
      'shopLogo': shopLogo,
      'shopBanner': shopBanner,
      'iban': iban,
      'businessLicense': businessLicense,
      'taxCertificate': taxCertificate,
      'identityProof': identityProof,
      'isVerified': isVerified,
      'isActive': isActive,
      'address': address,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  bool get isBuyer => roles.contains('buyer');
  bool get isSeller => roles.contains('seller');
  bool get isAdmin => roles.contains('admin');
}

/// User List Response
class UserListResponse {
  final bool success;
  final String message;
  final List<UserModel> users;
  final PaginationInfo pagination;

  UserListResponse({
    required this.success,
    required this.message,
    required this.users,
    required this.pagination,
  });

  factory UserListResponse.fromJson(Map<String, dynamic> json) {
    return UserListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      users:
          (json['data']?['users'] as List<dynamic>?)
              ?.map((e) => UserModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

/// Pagination Info
class PaginationInfo {
  final int page;
  final int limit;
  final int total;
  final int pages;

  PaginationInfo({
    required this.page,
    required this.limit,
    required this.total,
    required this.pages,
  });

  factory PaginationInfo.fromJson(Map<String, dynamic> json) {
    return PaginationInfo(
      page: json['page'] ?? 1,
      limit: json['limit'] ?? 10,
      total: json['total'] ?? 0,
      pages: json['pages'] ?? 1,
    );
  }
}

/// Buyer Stats Response
class BuyerStatsResponse {
  final bool success;
  final String message;
  final BuyerCounts counts;
  final List<UserModel> buyers;
  final PaginationInfo pagination;

  BuyerStatsResponse({
    required this.success,
    required this.message,
    required this.counts,
    required this.buyers,
    required this.pagination,
  });

  factory BuyerStatsResponse.fromJson(Map<String, dynamic> json) {
    return BuyerStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      counts: BuyerCounts.fromJson(json['data']?['counts'] ?? {}),
      buyers:
          (json['data']?['buyers'] as List<dynamic>?)
              ?.map((e) => UserModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

class BuyerCounts {
  final int total;
  final int active;
  final int inactive;

  BuyerCounts({
    required this.total,
    required this.active,
    required this.inactive,
  });

  factory BuyerCounts.fromJson(Map<String, dynamic> json) {
    return BuyerCounts(
      total: json['total'] ?? 0,
      active: json['active'] ?? 0,
      inactive: json['inactive'] ?? 0,
    );
  }
}

/// Seller Stats Response
class SellerStatsResponse {
  final bool success;
  final String message;
  final SellerCounts counts;
  final List<UserModel> sellers;
  final PaginationInfo pagination;

  SellerStatsResponse({
    required this.success,
    required this.message,
    required this.counts,
    required this.sellers,
    required this.pagination,
  });

  factory SellerStatsResponse.fromJson(Map<String, dynamic> json) {
    return SellerStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      counts: SellerCounts.fromJson(json['data']?['counts'] ?? {}),
      sellers:
          (json['data']?['sellers'] as List<dynamic>?)
              ?.map((e) => UserModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

class SellerCounts {
  final int total;
  final int verified;
  final int unverified;

  SellerCounts({
    required this.total,
    required this.verified,
    required this.unverified,
  });

  factory SellerCounts.fromJson(Map<String, dynamic> json) {
    return SellerCounts(
      total: json['total'] ?? 0,
      verified: json['verified'] ?? 0,
      unverified: json['unverified'] ?? 0,
    );
  }
}
