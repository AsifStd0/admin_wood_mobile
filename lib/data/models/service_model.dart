import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Service/Product Model
class ServiceModel {
  final String id;
  final SellerInfo sellerId;
  final String title;
  final String shortDescription;
  final String description;
  final String productType; // "Ready Product" or "Customize Product"
  final String category;
  final List<String> tags;
  final double price;
  final double? salePrice;
  final double? costPrice;
  final double taxRate;
  final String currency;
  final String priceUnit;
  final String? sku;
  final int stockQuantity;
  final int lowStockAlert;
  final double? weight;
  final Dimensions? dimensions;
  final List<Variant> variants;
  final String? featuredImage;
  final List<String> images;
  final String availability;
  final String location;
  final int completedProjects;
  final bool isActive;
  final Ratings ratings;
  final DateTime createdAt;
  final DateTime updatedAt;

  ServiceModel({
    required this.id,
    required this.sellerId,
    required this.title,
    required this.shortDescription,
    required this.description,
    required this.productType,
    required this.category,
    required this.tags,
    required this.price,
    this.salePrice,
    this.costPrice,
    required this.taxRate,
    required this.currency,
    required this.priceUnit,
    this.sku,
    required this.stockQuantity,
    required this.lowStockAlert,
    this.weight,
    this.dimensions,
    required this.variants,
    this.featuredImage,
    required this.images,
    required this.availability,
    required this.location,
    required this.completedProjects,
    required this.isActive,
    required this.ratings,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['_id'] ?? '',
      sellerId: SellerInfo.fromJson(json['sellerId'] ?? {}),
      title: json['title'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      description: json['description'] ?? '',
      productType: json['productType'] ?? '',
      category: json['category'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      price: (json['price'] ?? 0).toDouble(),
      salePrice: json['salePrice'] != null
          ? (json['salePrice'] as num).toDouble()
          : null,
      costPrice: json['costPrice'] != null
          ? (json['costPrice'] as num).toDouble()
          : null,
      taxRate: (json['taxRate'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
      priceUnit: json['priceUnit'] ?? '',
      sku: json['sku'],
      stockQuantity: json['stockQuantity'] ?? 0,
      lowStockAlert: json['lowStockAlert'] ?? 0,
      weight: json['weight'] != null
          ? (json['weight'] as num).toDouble()
          : null,
      dimensions: json['dimensions'] != null
          ? Dimensions.fromJson(json['dimensions'])
          : null,
      variants:
          (json['variants'] as List<dynamic>?)
              ?.map((e) => Variant.fromJson(e))
              .toList() ??
          [],
      featuredImage: json['featuredImage'],
      images: List<String>.from(json['images'] ?? []),
      availability: json['availability'] ?? '',
      location: json['location'] ?? '',
      completedProjects: json['completedProjects'] ?? 0,
      isActive: json['isActive'] ?? true,
      ratings: Ratings.fromJson(json['ratings'] ?? {}),
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  bool get isReadyProduct => productType == 'Ready Product';
  bool get isCustomizeProduct => productType == 'Customize Product';
}

class Dimensions {
  final double? length;
  final double? width;
  final double? height;
  final String? specification;

  Dimensions({this.length, this.width, this.height, this.specification});

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: json['length'] != null
          ? (json['length'] as num).toDouble()
          : null,
      width: json['width'] != null ? (json['width'] as num).toDouble() : null,
      height: json['height'] != null
          ? (json['height'] as num).toDouble()
          : null,
      specification: json['specification'],
    );
  }
}

class Variant {
  final String type;
  final String value;
  final double priceAdjustment;
  final String? id;

  Variant({
    required this.type,
    required this.value,
    required this.priceAdjustment,
    this.id,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      type: json['type'] ?? '',
      value: json['value'] ?? '',
      priceAdjustment: (json['priceAdjustment'] ?? 0).toDouble(),
      id: json['_id'],
    );
  }
}

class Ratings {
  final double average;
  final int count;

  Ratings({required this.average, required this.count});

  factory Ratings.fromJson(Map<String, dynamic> json) {
    return Ratings(
      average: (json['average'] ?? 0).toDouble(),
      count: json['count'] ?? 0,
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

/// Service List Response
class ServiceListResponse {
  final bool success;
  final String message;
  final List<ServiceModel> services;
  final PaginationInfo pagination;

  ServiceListResponse({
    required this.success,
    required this.message,
    required this.services,
    required this.pagination,
  });

  factory ServiceListResponse.fromJson(Map<String, dynamic> json) {
    return ServiceListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      services:
          (json['data']?['services'] as List<dynamic>?)
              ?.map((e) => ServiceModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

/// Service Stats Response
class ServiceStatsResponse {
  final bool success;
  final String message;
  final ServiceCounts counts;
  final List<ServiceModel> services;
  final PaginationInfo pagination;

  ServiceStatsResponse({
    required this.success,
    required this.message,
    required this.counts,
    required this.services,
    required this.pagination,
  });

  factory ServiceStatsResponse.fromJson(Map<String, dynamic> json) {
    return ServiceStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      counts: ServiceCounts.fromJson(json['data']?['counts'] ?? {}),
      services:
          (json['data']?['services'] as List<dynamic>?)
              ?.map((e) => ServiceModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

class ServiceCounts {
  final int total;
  final int active;
  final int inactive;

  ServiceCounts({
    required this.total,
    required this.active,
    required this.inactive,
  });

  factory ServiceCounts.fromJson(Map<String, dynamic> json) {
    return ServiceCounts(
      total: json['total'] ?? 0,
      active: json['active'] ?? 0,
      inactive: json['inactive'] ?? 0,
    );
  }
}

/// Order Stats Response
class OrderStatsResponse {
  final bool success;
  final String message;
  final OrderCounts counts;
  final List<OrderModel> orders;
  final PaginationInfo pagination;

  OrderStatsResponse({
    required this.success,
    required this.message,
    required this.counts,
    required this.orders,
    required this.pagination,
  });

  factory OrderStatsResponse.fromJson(Map<String, dynamic> json) {
    return OrderStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      counts: OrderCounts.fromJson(json['data']?['counts'] ?? {}),
      orders:
          (json['data']?['orders'] as List<dynamic>?)
              ?.map((e) => OrderModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

class OrderCounts {
  final int total;
  final int pending;
  final int accepted;
  final int completed;
  final int cancelled;

  OrderCounts({
    required this.total,
    required this.pending,
    required this.accepted,
    required this.completed,
    required this.cancelled,
  });

  factory OrderCounts.fromJson(Map<String, dynamic> json) {
    return OrderCounts(
      total: json['total'] ?? 0,
      pending: json['pending'] ?? 0,
      accepted: json['accepted'] ?? 0,
      completed: json['completed'] ?? 0,
      cancelled: json['cancelled'] ?? 0,
    );
  }
}

/// Order List Response (New API - without counts)
class OrderListResponse {
  final bool success;
  final String message;
  final List<OrderModel> orders;
  final PaginationInfo pagination;

  OrderListResponse({
    required this.success,
    required this.message,
    required this.orders,
    required this.pagination,
  });

  factory OrderListResponse.fromJson(Map<String, dynamic> json) {
    return OrderListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      orders: (json['data']?['orders'] as List<dynamic>?)
              ?.map((e) => OrderModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}
