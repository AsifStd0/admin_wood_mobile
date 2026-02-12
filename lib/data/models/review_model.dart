import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Review Model
class ReviewModel {
  final String id;
  final String orderId;
  final ServiceInfo serviceId;
  final BuyerInfo buyerId;
  final SellerInfo sellerId;
  final int rating;
  final String comment;
  final List<String> images;
  final bool isApproved;
  final DateTime createdAt;
  final DateTime updatedAt;

  ReviewModel({
    required this.id,
    required this.orderId,
    required this.serviceId,
    required this.buyerId,
    required this.sellerId,
    required this.rating,
    required this.comment,
    required this.images,
    required this.isApproved,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['_id'] ?? '',
      orderId: json['orderId'] ?? '',
      serviceId: ServiceInfo.fromJson(json['serviceId'] ?? {}),
      buyerId: BuyerInfo.fromJson(json['buyerId'] ?? {}),
      sellerId: SellerInfo.fromJson(json['sellerId'] ?? {}),
      rating: json['rating'] ?? 0,
      comment: json['comment'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      isApproved: json['isApproved'] ?? false,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}

/// Review List Response
class ReviewListResponse {
  final bool success;
  final String message;
  final List<ReviewModel> reviews;
  final PaginationInfo pagination;

  ReviewListResponse({
    required this.success,
    required this.message,
    required this.reviews,
    required this.pagination,
  });

  factory ReviewListResponse.fromJson(Map<String, dynamic> json) {
    return ReviewListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      reviews: (json['data']?['reviews'] as List<dynamic>?)
              ?.map((e) => ReviewModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}
