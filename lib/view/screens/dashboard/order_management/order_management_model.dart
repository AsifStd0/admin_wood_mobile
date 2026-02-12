// Order Management Model - Using OrderModel from data/models/dashboard_model.dart
// This file provides a compatibility layer for the existing UI

import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/other_model.dart';

/// Order wrapper - converts OrderModel to Order for backward compatibility
extension OrderModelExtension on OrderModel {
  Order toOrder() {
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
          price: pricing.finalAmount / quantity, // Calculate per item price
          image: '', // Not available in API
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
        return 'confirmed';
      case 'completed':
        return 'delivered';
      case 'cancelled':
        return 'cancelled';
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
