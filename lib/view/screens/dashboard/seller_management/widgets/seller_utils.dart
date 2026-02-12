import 'package:flutter/material.dart';

/// Utility class for seller management helper methods
class SellerUtils {
  /// Get color for seller status
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'verified':
        return Colors.green;
      case 'unverified':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// Get icon for seller status
  static IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'verified':
        return Icons.verified;
      case 'unverified':
        return Icons.pending;
      default:
        return Icons.person;
    }
  }

  /// Get color for warning severity
  static Color getWarningColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow[700]!;
      default:
        return Colors.grey;
    }
  }

  /// Format date
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
