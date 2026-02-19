import 'package:wood_service_admin/data/models/user_model.dart';

/// Advertisement Model
class AdvertisementModel {
  final String id;
  final ServiceInfo serviceId;
  final String status; // "pending", "approved", "rejected"
  final int position;
  final bool isActive;
  final DateTime startDate;
  final DateTime endDate;
  final String? rejectionReason;
  final String? approvedBy;
  final UserModel? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isCurrentlyActive;

  AdvertisementModel({
    required this.id,
    required this.serviceId,
    required this.status,
    required this.position,
    required this.isActive,
    required this.startDate,
    required this.endDate,
    this.rejectionReason,
    this.approvedBy,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.isCurrentlyActive,
  });

  factory AdvertisementModel.fromJson(Map<String, dynamic> json) {
    return AdvertisementModel(
      id: json['_id'] ?? json['id'] ?? '',
      serviceId: ServiceInfo.fromJson(json['serviceId'] ?? {}),
      status: json['status'] ?? 'pending',
      position: json['position'] ?? 0,
      isActive: json['isActive'] ?? true,
      startDate: DateTime.parse(
        json['startDate'] ?? DateTime.now().toIso8601String(),
      ),
      endDate: DateTime.parse(
        json['endDate'] ?? DateTime.now().toIso8601String(),
      ),
      rejectionReason: json['rejectionReason'],
      approvedBy: json['approvedBy'] != null
          ? (json['approvedBy'] is String
                ? json['approvedBy'] as String
                : (json['approvedBy'] as Map<String, dynamic>)['_id']
                      as String?)
          : null,
      createdBy: json['createdBy'] != null
          ? (json['createdBy'] is String
                ? null // If it's just an ID string, we can't create UserModel
                : UserModel.fromJson(json['createdBy'] as Map<String, dynamic>))
          : null,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
      isCurrentlyActive: json['isCurrentlyActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId.id,
      'position': position,
      'isActive': isActive,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
    };
  }
}

/// Service Info (simplified for advertisements)
class ServiceInfo {
  final String id;
  final String title;
  final String? shortDescription;
  final String? category;
  final double price;
  final List<String> images;

  ServiceInfo({
    required this.id,
    required this.title,
    this.shortDescription,
    this.category,
    required this.price,
    required this.images,
  });

  factory ServiceInfo.fromJson(Map<String, dynamic> json) {
    return ServiceInfo(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      shortDescription: json['shortDescription'],
      category: json['category'],
      price: (json['price'] ?? 0).toDouble(),
      images: List<String>.from(json['images'] ?? []),
    );
  }
}

/// Advertisement List Response
class AdvertisementListResponse {
  final bool success;
  final String message;
  final List<AdvertisementModel> advertisements;
  final PaginationInfo pagination;

  AdvertisementListResponse({
    required this.success,
    required this.message,
    required this.advertisements,
    required this.pagination,
  });

  factory AdvertisementListResponse.fromJson(Map<String, dynamic> json) {
    return AdvertisementListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      advertisements:
          (json['data']?['advertisements'] as List<dynamic>?)
              ?.map((e) => AdvertisementModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(
        _normalizePagination(json['data']?['pagination'] ?? {}),
      ),
    );
  }

  /// Normalize pagination JSON to match PaginationInfo structure
  static Map<String, dynamic> _normalizePagination(Map<String, dynamic> json) {
    // Handle both 'pages' and 'totalPages' keys
    if (json.containsKey('totalPages') && !json.containsKey('pages')) {
      json['pages'] = json['totalPages'];
    }
    return json;
  }
}

/// Advertisement Response (for single advertisement)
class AdvertisementResponse {
  final bool success;
  final String message;
  final AdvertisementModel advertisement;

  AdvertisementResponse({
    required this.success,
    required this.message,
    required this.advertisement,
  });

  factory AdvertisementResponse.fromJson(Map<String, dynamic> json) {
    return AdvertisementResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      advertisement: AdvertisementModel.fromJson(json['data'] ?? {}),
    );
  }
}
