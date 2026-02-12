import 'package:flutter/material.dart';

/// Utility class for buyer management helper methods
class BuyerUtils {
  /// Format date
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  /// Get status color
  static Color getStatusColor(bool isActive) {
    return isActive ? Colors.green : Colors.red;
  }

  /// Get status text
  static String getStatusText(bool isActive) {
    return isActive ? 'Active' : 'Inactive';
  }

  /// Get verified color
  static Color getVerifiedColor(bool isVerified) {
    return isVerified ? Colors.green : Colors.orange;
  }
}
