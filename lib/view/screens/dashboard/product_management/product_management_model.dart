// Product Management Model - Using ServiceModel from data/models/service_model.dart
// This file provides a compatibility layer for the existing UI

import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/data/models/service_model.dart';

/// Product wrapper - converts ServiceModel to Product for backward compatibility
extension ProductExtension on ServiceModel {
  Product toProduct() {
    return Product(
      id: id,
      name: title,
      description: description,
      price: salePrice ?? price,
      category: category,
      sellerId: sellerId.id,
      sellerName: sellerId.businessName ?? sellerId.name,
      images: images.isNotEmpty
          ? images
          : (featuredImage != null ? [featuredImage!] : []),
      isActive: isActive,
      isApproved: isActive, // Assuming active means approved
      isFeatured: false, // Not available in API
      isBlocked: !isActive,
      stock: stockQuantity,
      createdAt: createdAt,
      rating: ratings.average,
      reviewCount: ratings.count,
    );
  }
}
