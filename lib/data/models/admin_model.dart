/// Admin Model based on MongoDB structure and API response
class AdminModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final List<String> roles;
  final String? profileImage;
  final Map<String, dynamic>? address;
  final String? businessName;
  final String? shopName;
  final String? businessDescription;
  final String? businessAddress;
  final String? iban;
  final String? shopLogo;
  final String? shopBanner;
  final String? businessLicense;
  final String? taxCertificate;
  final String? identityProof;

  AdminModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.roles,
    this.profileImage,
    this.address,
    this.businessName,
    this.shopName,
    this.businessDescription,
    this.businessAddress,
    this.iban,
    this.shopLogo,
    this.shopBanner,
    this.businessLicense,
    this.taxCertificate,
    this.identityProof,
  });

  /// Create AdminModel from JSON (API response)
  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      roles: json['roles'] != null
          ? List<String>.from(json['roles'])
          : ['admin'],
      profileImage: json['profileImage'],
      address: json['address'] != null && json['address'] is Map
          ? Map<String, dynamic>.from(json['address'])
          : null,
      businessName: json['businessName'],
      shopName: json['shopName'],
      businessDescription: json['businessDescription'],
      businessAddress: json['businessAddress'],
      iban: json['iban'],
      shopLogo: json['shopLogo'],
      shopBanner: json['shopBanner'],
      businessLicense: json['businessLicense'],
      taxCertificate: json['taxCertificate'],
      identityProof: json['identityProof'],
    );
  }

  /// Convert AdminModel to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'roles': roles,
      'profileImage': profileImage,
      'address': address,
      'businessName': businessName,
      'shopName': shopName,
      'businessDescription': businessDescription,
      'businessAddress': businessAddress,
      'iban': iban,
      'shopLogo': shopLogo,
      'shopBanner': shopBanner,
      'businessLicense': businessLicense,
      'taxCertificate': taxCertificate,
      'identityProof': identityProof,
    };
  }

  /// Check if user is admin
  bool get isAdmin => roles.contains('admin');

  /// Create a copy with updated fields
  AdminModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    List<String>? roles,
    String? profileImage,
    Map<String, dynamic>? address,
    String? businessName,
    String? shopName,
    String? businessDescription,
    String? businessAddress,
    String? iban,
    String? shopLogo,
    String? shopBanner,
    String? businessLicense,
    String? taxCertificate,
    String? identityProof,
  }) {
    return AdminModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      roles: roles ?? this.roles,
      profileImage: profileImage ?? this.profileImage,
      address: address ?? this.address,
      businessName: businessName ?? this.businessName,
      shopName: shopName ?? this.shopName,
      businessDescription: businessDescription ?? this.businessDescription,
      businessAddress: businessAddress ?? this.businessAddress,
      iban: iban ?? this.iban,
      shopLogo: shopLogo ?? this.shopLogo,
      shopBanner: shopBanner ?? this.shopBanner,
      businessLicense: businessLicense ?? this.businessLicense,
      taxCertificate: taxCertificate ?? this.taxCertificate,
      identityProof: identityProof ?? this.identityProof,
    );
  }

  @override
  String toString() {
    return 'AdminModel(id: $id, name: $name, email: $email, roles: $roles)';
  }
}

/// Login Request Model
class LoginRequest {
  final String email;
  final String password;
  final String role;

  LoginRequest({
    required this.email,
    required this.password,
    this.role = 'admin',
  });

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password, 'role': role};
  }
}

/// Login Response Model based on actual API response structure
class LoginResponse {
  final bool success;
  final String? token;
  final String? refreshToken;
  final AdminModel? admin;
  final String? message;

  LoginResponse({
    required this.success,
    this.token,
    this.refreshToken,
    this.admin,
    this.message,
  });

  /// Parse from actual API response structure:
  /// {
  ///   "success": true,
  ///   "message": "Login successful",
  ///   "data": {
  ///     "user": { ... },
  ///     "token": "..."
  ///   }
  /// }
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    AdminModel? admin;
    String? token;

    if (data != null && data is Map<String, dynamic>) {
      // Extract token from data.token
      token = data['token'] ?? null;

      // Extract user from data.user
      if (data['user'] != null && data['user'] is Map) {
        admin = AdminModel.fromJson(data['user'] as Map<String, dynamic>);
      }
    }

    return LoginResponse(
      success: json['success'] ?? false,
      token: token,
      refreshToken: json['refreshToken'] ?? null,
      admin: admin,
      message: json['message'] ?? null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'token': token,
      'refreshToken': refreshToken,
      'admin': admin?.toJson(),
      'message': message,
    };
  }
}
