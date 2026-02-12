// Review UI Model - Wrapper for ReviewModel
import 'package:wood_service_admin/data/models/review_model.dart';

/// Review wrapper for UI compatibility
class Review {
  final String id;
  final String orderId;
  final String productName;
  final String productCategory;
  final String buyerName;
  final String buyerEmail;
  final String sellerName;
  final String sellerEmail;
  final int rating;
  final String comment;
  final List<String> images;
  final bool isApproved;
  final DateTime createdAt;
  final DateTime updatedAt;

  Review({
    required this.id,
    required this.orderId,
    required this.productName,
    required this.productCategory,
    required this.buyerName,
    required this.buyerEmail,
    required this.sellerName,
    required this.sellerEmail,
    required this.rating,
    required this.comment,
    required this.images,
    required this.isApproved,
    required this.createdAt,
    required this.updatedAt,
  });
}

/// Extension to convert ReviewModel to Review
extension ReviewModelExtension on ReviewModel {
  Review toReview() {
    return Review(
      id: id,
      orderId: orderId,
      productName: serviceId.title,
      productCategory: serviceId.category ?? '',
      buyerName: buyerId.name,
      buyerEmail: buyerId.email ?? '',
      sellerName: sellerId.name,
      sellerEmail: sellerId.email ?? '',
      rating: rating,
      comment: comment,
      images: images,
      isApproved: isApproved,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
