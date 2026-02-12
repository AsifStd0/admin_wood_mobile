import 'package:flutter/material.dart';

class AnnouncementUtils {
  /// Get color for announcement type
  static Color getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'urgent':
        return Colors.red;
      case 'warning':
        return Colors.orange;
      case 'promotion':
        return Colors.green;
      case 'maintenance':
        return Colors.blue;
      case 'update':
        return Colors.teal;
      case 'welcome':
        return Colors.purple;
      case 'reminder':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  /// Get icon for announcement type
  static IconData getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'urgent':
        return Icons.warning;
      case 'warning':
        return Icons.error;
      case 'promotion':
        return Icons.local_offer;
      case 'maintenance':
        return Icons.build;
      case 'update':
        return Icons.update;
      case 'welcome':
        return Icons.emoji_emotions;
      case 'reminder':
        return Icons.notifications;
      default:
        return Icons.announcement;
    }
  }

  /// Get color for priority
  static Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'normal':
        return Colors.blue;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  /// Get icon for priority
  static IconData getPriorityIcon(String priority) {
    switch (priority.toLowerCase()) {
      case 'critical':
        return Icons.error;
      case 'high':
        return Icons.priority_high;
      case 'normal':
        return Icons.check_circle;
      case 'low':
        return Icons.low_priority;
      default:
        return Icons.circle;
    }
  }

  /// Get color for status
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'sent':
        return Colors.green;
      case 'draft':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// Get icon for status
  static IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'sent':
        return Icons.send;
      case 'draft':
        return Icons.edit;
      default:
        return Icons.circle;
    }
  }

  /// Format date
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  /// Format date with time
  static String formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  /// Get relative time (e.g., "2 days ago")
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }
}
