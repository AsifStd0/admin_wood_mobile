import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/product_model.dart';

class ProductUtils {
  /// Get status color based on product status
  static Color getStatusColor(Product product) {
    if (product.isBlocked) {
      return Colors.red;
    } else if (!product.isApproved) {
      return Colors.orange;
    } else if (product.isActive) {
      return Colors.green;
    } else {
      return Colors.grey;
    }
  }

  /// Get status icon based on product status
  static IconData getStatusIcon(Product product) {
    if (product.isBlocked) {
      return Icons.block;
    } else if (!product.isApproved) {
      return Icons.pending;
    } else if (product.isActive) {
      return Icons.check_circle;
    } else {
      return Icons.pause_circle;
    }
  }

  /// Get status text
  static String getStatusText(Product product) {
    if (product.isBlocked) {
      return 'Blocked';
    } else if (!product.isApproved) {
      return 'Pending';
    } else if (product.isActive) {
      return 'Active';
    } else {
      return 'Inactive';
    }
  }

  /// Get stock color
  static Color getStockColor(int stock) {
    if (stock == 0) {
      return Colors.red;
    } else if (stock <= 10) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  /// Get stock text
  static String getStockText(int stock) {
    if (stock == 0) {
      return 'Out of Stock';
    } else if (stock <= 10) {
      return 'Low Stock ($stock)';
    } else {
      return 'In Stock ($stock)';
    }
  }

  /// Format date
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
