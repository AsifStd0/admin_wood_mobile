// Order Management Model - Using OrderModel from data/models/dashboard_model.dart
// This file provides a compatibility layer for the existing UI

import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/other_model.dart';

/// Order wrapper - converts OrderModel to Order for backward compatibility
extension OrderModelExtension on OrderModel {
  Order toOrder() {
    // Get product image from order images if available
    String productImage = '';
    if (images.isNotEmpty) {
      productImage = images.first;
    }

    // Convert OrderModel to Order
    return Order(
      id: id,
      buyerId: buyerId.id,
      buyerName: buyerId.name,
      sellerId: sellerId.id,
      sellerName: sellerId.businessName ?? sellerId.name,
      items: [
        OrderItem(
          productId: serviceId.id,
          productName: serviceId.title,
          quantity: quantity,
          price: quantity > 0 ? pricing.finalAmount / quantity : 0,
          image: productImage,
        ),
      ],
      totalAmount: pricing.finalAmount,
      status: _mapStatus(status),
      paymentStatus: _mapPaymentStatus(pricing.paymentMethod),
      orderDate: timeline.orderedAt,
      deliveryDate: timeline.completedAt,
      shippingAddress: orderDetails.location,
    );
  }

  // Map API status to UI status
  String _mapStatus(String apiStatus) {
    switch (apiStatus.toLowerCase()) {
      case 'pending':
        return 'pending';
      case 'accepted':
        return 'accepted';
      case 'in-progress':
      case 'in_progress':
        return 'in-progress';
      case 'completed':
        return 'completed';
      case 'cancelled':
        return 'cancelled';
      case 'rejected':
        return 'rejected';
      default:
        return apiStatus.toLowerCase();
    }
  }

  // Map payment method to payment status
  String _mapPaymentStatus(String paymentMethod) {
    // If payment method exists, assume paid
    if (paymentMethod.isNotEmpty) {
      return 'paid';
    }
    return 'pending';
  }
}
