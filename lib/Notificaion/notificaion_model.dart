// Add to your models file
class AdminNotification {
  final String id;
  final String title;
  final String message;
  final String type; // 'order', 'seller', 'system', 'warning'
  final DateTime timestamp;
  final bool isRead;
  final Map<String, dynamic>?
  data; // Additional data for specific notification types
  final String? actionRoute; // Route to navigate when tapped

  AdminNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.data,
    this.actionRoute,
  });
}
