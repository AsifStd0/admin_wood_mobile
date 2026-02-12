import 'package:wood_service_admin/data/models/dashboard_model_home.dart';

/// Order Model
class OrderModel {
  final String id;
  final OrderDetails orderDetails;
  final Pricing pricing;
  final Timeline timeline;
  final Rating? rating;
  final BuyerInfo buyerId;
  final SellerInfo sellerId;
  final ServiceInfo serviceId;
  final int quantity;
  final List<dynamic> selectedVariants;
  final String status;
  final List<String> images;
  final List<dynamic> notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.orderDetails,
    required this.pricing,
    required this.timeline,
    this.rating,
    required this.buyerId,
    required this.sellerId,
    required this.serviceId,
    required this.quantity,
    required this.selectedVariants,
    required this.status,
    required this.images,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      orderDetails: OrderDetails.fromJson(json['orderDetails'] ?? {}),
      pricing: Pricing.fromJson(json['pricing'] ?? {}),
      timeline: Timeline.fromJson(json['timeline'] ?? {}),
      rating: json['rating'] != null ? Rating.fromJson(json['rating']) : null,
      buyerId: BuyerInfo.fromJson(json['buyerId'] ?? {}),
      sellerId: SellerInfo.fromJson(json['sellerId'] ?? {}),
      serviceId: ServiceInfo.fromJson(json['serviceId'] ?? {}),
      quantity: json['quantity'] ?? 0,
      selectedVariants: json['selectedVariants'] ?? [],
      status: json['status'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      notes: json['notes'] ?? [],
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}

class OrderDetails {
  final String description;
  final String location;
  final DateTime preferredDate;
  final String estimatedDuration;
  final String specialRequirements;

  OrderDetails({
    required this.description,
    required this.location,
    required this.preferredDate,
    required this.estimatedDuration,
    required this.specialRequirements,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      description: json['description'] ?? '',
      location: json['location'] ?? '',
      preferredDate: DateTime.parse(
        json['preferredDate'] ?? DateTime.now().toIso8601String(),
      ),
      estimatedDuration: json['estimatedDuration'] ?? '',
      specialRequirements: json['specialRequirements'] ?? '',
    );
  }
}

class Pricing {
  final double unitPrice;
  final double basePrice;
  final bool useSalePrice;
  final double salePrice;
  final double taxRate;
  final double taxAmount;
  final double finalAmount;
  final String currency;
  final String paymentMethod;

  Pricing({
    required this.unitPrice,
    required this.basePrice,
    required this.useSalePrice,
    required this.salePrice,
    required this.taxRate,
    required this.taxAmount,
    required this.finalAmount,
    required this.currency,
    required this.paymentMethod,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) {
    return Pricing(
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
      basePrice: (json['basePrice'] ?? 0).toDouble(),
      useSalePrice: json['useSalePrice'] ?? false,
      salePrice: (json['salePrice'] ?? 0).toDouble(),
      taxRate: (json['taxRate'] ?? 0).toDouble(),
      taxAmount: (json['taxAmount'] ?? 0).toDouble(),
      finalAmount: (json['finalAmount'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
      paymentMethod: json['paymentMethod'] ?? '',
    );
  }
}

class Timeline {
  final DateTime orderedAt;
  final DateTime? acceptedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;

  Timeline({
    required this.orderedAt,
    this.acceptedAt,
    this.startedAt,
    this.completedAt,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      orderedAt: DateTime.parse(
        json['orderedAt'] ?? DateTime.now().toIso8601String(),
      ),
      acceptedAt: json['acceptedAt'] != null
          ? DateTime.parse(json['acceptedAt'])
          : null,
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
    );
  }
}

class Rating {
  final int score;
  final String review;
  final DateTime ratedAt;

  Rating({required this.score, required this.review, required this.ratedAt});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      score: json['score'] ?? 0,
      review: json['review'] ?? '',
      ratedAt: DateTime.parse(
        json['ratedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}

class BuyerInfo {
  final String id;
  final String name;
  final String? email;
  final String? phone;

  BuyerInfo({required this.id, required this.name, this.email, this.phone});

  factory BuyerInfo.fromJson(Map<String, dynamic> json) {
    return BuyerInfo(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class SellerInfo {
  final String id;
  final String name;
  final String? email;
  final String? phone;
  final String? businessName;
  final String? shopName;

  SellerInfo({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.businessName,
    this.shopName,
  });

  factory SellerInfo.fromJson(Map<String, dynamic> json) {
    return SellerInfo(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone'],
      businessName: json['businessName'],
      shopName: json['shopName'],
    );
  }
}

class ServiceInfo {
  final String id;
  final String title;
  final String? category;

  ServiceInfo({required this.id, required this.title, this.category});

  factory ServiceInfo.fromJson(Map<String, dynamic> json) {
    return ServiceInfo(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'],
    );
  }
}

/// User Model for Recent Activity (simplified)
class RecentUserModel {
  final String id;
  final String name;
  final String email;
  final List<String> roles;
  final DateTime createdAt;

  RecentUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.roles,
    required this.createdAt,
  });

  factory RecentUserModel.fromJson(Map<String, dynamic> json) {
    return RecentUserModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}

/// Dashboard Response Model
class DashboardResponse {
  final bool success;
  final String message;
  final DashboardStatsModel stats;

  DashboardResponse({
    required this.success,
    required this.message,
    required this.stats,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      stats: DashboardStatsModel.fromJson(json['data']?['stats'] ?? {}),
    );
  }
}
