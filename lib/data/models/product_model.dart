// product_model.dart
import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String sellerId;
  final String sellerName;
  final List<String> images;
  final bool isActive;
  final bool isApproved;
  final bool isFeatured;
  final bool isBlocked;
  final int stock;
  final DateTime createdAt;
  final double rating;
  final int reviewCount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.sellerId,
    required this.sellerName,
    required this.images,
    required this.isActive,
    required this.isApproved,
    required this.isFeatured,
    required this.isBlocked,
    required this.stock,
    required this.createdAt,
    required this.rating,
    required this.reviewCount,
  });

  // CopyWith method for easy updates
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? sellerId,
    String? sellerName,
    List<String>? images,
    bool? isActive,
    bool? isApproved,
    bool? isFeatured,
    bool? isBlocked,
    int? stock,
    DateTime? createdAt,
    double? rating,
    int? reviewCount,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      images: images ?? this.images,
      isActive: isActive ?? this.isActive,
      isApproved: isApproved ?? this.isApproved,
      isFeatured: isFeatured ?? this.isFeatured,
      isBlocked: isBlocked ?? this.isBlocked,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }

  // FromJson method for API data
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      category: json['category'] ?? '',
      sellerId: json['sellerId'] ?? '',
      sellerName: json['sellerName'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      isActive: json['isActive'] ?? false,
      isApproved: json['isApproved'] ?? false,
      isFeatured: json['isFeatured'] ?? false,
      isBlocked: json['isBlocked'] ?? false,
      stock: json['stock'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  // ToJson method for API calls
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'images': images,
      'isActive': isActive,
      'isApproved': isApproved,
      'isFeatured': isFeatured,
      'isBlocked': isBlocked,
      'stock': stock,
      'createdAt': createdAt.toIso8601String(),
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  // Helper methods for business logic
  bool get isPendingApproval => !isApproved && !isBlocked;
  bool get canBeActivated => isApproved && !isBlocked && stock > 0;
  bool get needsAttention => stock <= 10 || !isApproved || isBlocked;

  // Status getter for display
  String get status {
    if (isBlocked) return 'Blocked';
    if (!isApproved) return 'Pending Approval';
    if (!isActive) return 'Inactive';
    if (stock == 0) return 'Out of Stock';
    if (stock <= 10) return 'Low Stock';
    return 'Active';
  }

  // Color getter for status indicators
  Color get statusColor {
    if (isBlocked) return Colors.red;
    if (!isApproved) return Colors.orange;
    if (!isActive) return Colors.grey;
    if (stock == 0) return Colors.red;
    if (stock <= 10) return Colors.orange;
    return Colors.green;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, status: $status)';
  }
}
