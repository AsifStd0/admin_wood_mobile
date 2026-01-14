import 'package:flutter/material.dart';
import 'package:wood_service_admin/Notificaion/notificaion_model.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class NotificationScreen extends StatefulWidget {
  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<AdminNotification> notifications = [
    AdminNotification(
      id: '1',
      title: 'New Order Received',
      message: 'Order ORD-006 has been placed by Michael Chen',
      type: 'order',
      timestamp: DateTime.now().subtract(Duration(minutes: 5)),
      isRead: false,
      data: {'orderId': 'ORD-006', 'buyerName': 'Michael Chen'},
      actionRoute: '/orders',
    ),
    AdminNotification(
      id: '2',
      title: 'Seller Application Pending',
      message: 'WoodCraft Enterprises is waiting for approval',
      type: 'seller',
      timestamp: DateTime.now().subtract(Duration(minutes: 15)),
      isRead: false,
      data: {'sellerId': '6', 'businessName': 'WoodCraft Enterprises'},
      actionRoute: '/sellers',
    ),
    AdminNotification(
      id: '3',
      title: 'Payment Failed',
      message: 'Payment for order ORD-004 has failed',
      type: 'order',
      timestamp: DateTime.now().subtract(Duration(hours: 1)),
      isRead: true,
      data: {'orderId': 'ORD-004', 'issue': 'payment_failed'},
      actionRoute: '/orders',
    ),
    AdminNotification(
      id: '4',
      title: 'System Maintenance',
      message: 'Scheduled maintenance tonight from 2:00 AM to 4:00 AM',
      type: 'system',
      timestamp: DateTime.now().subtract(Duration(hours: 2)),
      isRead: true,
    ),
    AdminNotification(
      id: '5',
      title: 'High Refund Rate Alert',
      message: 'Seller "TimberCraft Woods" has a 15% refund rate this month',
      type: 'warning',
      timestamp: DateTime.now().subtract(Duration(hours: 3)),
      isRead: false,
      data: {
        'sellerId': '1',
        'sellerName': 'TimberCraft Woods',
        'refundRate': 15.0,
      },
      actionRoute: '/sellers',
    ),
    AdminNotification(
      id: '6',
      title: 'New Seller Approved',
      message: 'OakWorks Furniture has been approved and is now active',
      type: 'seller',
      timestamp: DateTime.now().subtract(Duration(hours: 4)),
      isRead: true,
      data: {'sellerId': '2', 'businessName': 'OakWorks Furniture'},
    ),
    AdminNotification(
      id: '7',
      title: 'Order Delayed',
      message: 'Order ORD-003 shipment is delayed by 2 days',
      type: 'order',
      timestamp: DateTime.now().subtract(Duration(hours: 5)),
      isRead: false,
      data: {'orderId': 'ORD-003', 'delayDays': 2},
      actionRoute: '/orders',
    ),
    AdminNotification(
      id: '8',
      title: 'Low Inventory Alert',
      message: '5 products are running low on stock',
      type: 'warning',
      timestamp: DateTime.now().subtract(Duration(hours: 6)),
      isRead: true,
      data: {'lowStockCount': 5},
      actionRoute: '/inventory',
    ),
    AdminNotification(
      id: '9',
      title: 'New Feature Available',
      message: 'Advanced analytics dashboard is now available',
      type: 'system',
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      isRead: true,
    ),
    AdminNotification(
      id: '10',
      title: 'Suspicious Activity Detected',
      message: 'Multiple failed login attempts detected from unknown IP',
      type: 'warning',
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      isRead: false,
      data: {'ipAddress': '192.168.1.100', 'attempts': 5},
    ),
  ];

  String _filter = 'All';
  bool _isLoading = false;
  bool _showOnlyUnread = false;

  List<AdminNotification> get filteredNotifications {
    var filtered = notifications;

    // Apply read/unread filter
    if (_showOnlyUnread) {
      filtered = filtered
          .where((notification) => !notification.isRead)
          .toList();
    }

    // Apply type filter
    if (_filter != 'All') {
      filtered = filtered
          .where((notification) => notification.type == _filter.toLowerCase())
          .toList();
    }

    // Sort by timestamp (newest first)
    filtered.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return filtered;
  }

  int get unreadCount {
    return notifications.where((notification) => !notification.isRead).length;
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'order':
        return Colors.blue;
      case 'seller':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'system':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'order':
        return Icons.shopping_cart;
      case 'seller':
        return Icons.people;
      case 'warning':
        return Icons.warning;
      case 'system':
        return Icons.settings;
      default:
        return Icons.notifications;
    }
  }

  void _markAsRead(AdminNotification notification) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 300));

    setState(() {
      notifications = notifications.map((n) {
        if (n.id == notification.id) {
          return AdminNotification(
            id: n.id,
            title: n.title,
            message: n.message,
            type: n.type,
            timestamp: n.timestamp,
            isRead: true,
            data: n.data,
            actionRoute: n.actionRoute,
          );
        }
        return n;
      }).toList();
      _isLoading = false;
    });
  }

  void _markAllAsRead() async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      notifications = notifications
          .map(
            (n) => AdminNotification(
              id: n.id,
              title: n.title,
              message: n.message,
              type: n.type,
              timestamp: n.timestamp,
              isRead: true,
              data: n.data,
              actionRoute: n.actionRoute,
            ),
          )
          .toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('All notifications marked as read'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _deleteNotification(AdminNotification notification) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 300));

    setState(() {
      notifications.removeWhere((n) => n.id == notification.id);
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notification deleted'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _clearAllNotifications() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Notifications'),
        content: Text(
          'Are you sure you want to delete all notifications? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _performClearAll();
            },
            child: Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _performClearAll() async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      notifications.clear();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('All notifications cleared'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleNotificationTap(AdminNotification notification) {
    // Mark as read when tapped
    if (!notification.isRead) {
      _markAsRead(notification);
    }

    // Handle navigation if action route is provided
    if (notification.actionRoute != null) {
      // You can implement navigation logic here based on the route
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Navigating to: ${notification.actionRoute}'),
          duration: Duration(seconds: 1),
        ),
      );
    }

    // Show detailed view for important notifications
    if (notification.type == 'warning') {
      _showNotificationDetails(notification);
    }
  }

  void _showNotificationDetails(AdminNotification notification) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => NotificationDetailSheet(notification: notification),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Notifications', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: _isLoading
            ? _buildLoadingScreen()
            : Column(
                children: [
                  // Header with quick actions
                  _buildHeaderSection(),

                  // Filter chips
                  _buildFilterSection(),

                  // Notifications list
                  Expanded(child: _buildNotificationsList()),
                ],
              ),
      ),
      floatingActionButton: unreadCount > 0
          ? FloatingActionButton(
              onPressed: _markAllAsRead,
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              child: Icon(Icons.mark_email_read),
              mini: true,
            )
          : null,
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Updating notifications...',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 4),
              Text(
                '$unreadCount unread ${unreadCount == 1 ? 'notification' : 'notifications'}',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
          Spacer(),
          if (notifications.isNotEmpty) ...[
            IconButton(
              icon: Icon(Icons.checklist, color: Colors.blue),
              tooltip: 'Mark all as read',
              onPressed: _markAllAsRead,
            ),
            IconButton(
              icon: Icon(Icons.delete_sweep, color: Colors.red),
              tooltip: 'Clear all',
              onPressed: _clearAllNotifications,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Column(
        children: [
          // Toggle for unread only
          Row(
            children: [
              Icon(Icons.filter_list, size: 16, color: Colors.grey[600]),
              SizedBox(width: 8),
              Text(
                'Filters',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              Spacer(),
              Row(
                children: [
                  Text(
                    'Unread only',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  Switch(
                    value: _showOnlyUnread,
                    onChanged: (value) =>
                        setState(() => _showOnlyUnread = value),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    // visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 8),

          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Order', 'Seller', 'Warning', 'System']
                  .map(
                    (type) => Container(
                      margin: EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: _filter == type,
                        onSelected: (selected) =>
                            setState(() => _filter = type),
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          color: _filter == type
                              ? Colors.white
                              : Colors.grey[700],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsList() {
    final displayNotifications = filteredNotifications;

    return displayNotifications.isEmpty
        ? _buildEmptyState()
        : RefreshIndicator(
            onRefresh: () async {
              // Implement refresh logic here
              await Future.delayed(Duration(seconds: 1));
              setState(() {});
            },
            child: ListView.builder(
              padding: EdgeInsets.all(0),
              itemCount: displayNotifications.length,
              itemBuilder: (context, index) {
                final notification = displayNotifications[index];
                return _buildNotificationItem(notification);
              },
            ),
          );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          SizedBox(height: 16),
          Text(
            'No notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            _showOnlyUnread
                ? 'You\'re all caught up! No unread notifications.'
                : 'No notifications to display',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          if (_showOnlyUnread)
            ElevatedButton(
              onPressed: () => setState(() => _showOnlyUnread = false),
              child: Text('Show All Notifications'),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(AdminNotification notification) {
    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) => _deleteNotification(notification),
      child: Material(
        color: notification.isRead ? Colors.white : Colors.blue[50],
        child: InkWell(
          onTap: () => _handleNotificationTap(notification),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Notification Icon
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getNotificationColor(
                      notification.type,
                    ).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getNotificationIcon(notification.type),
                    size: 20,
                    color: _getNotificationColor(notification.type),
                  ),
                ),
                SizedBox(width: 12),

                // Notification Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              notification.title,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: notification.isRead
                                    ? FontWeight.w500
                                    : FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                          if (!notification.isRead)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        notification.message,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6),
                      Text(
                        _formatTimeAgo(notification.timestamp),
                        style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ),

                // Action Menu
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'mark_read':
                        if (!notification.isRead) _markAsRead(notification);
                        break;
                      case 'mark_unread':
                        // Implement mark as unread
                        break;
                      case 'delete':
                        _deleteNotification(notification);
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    if (!notification.isRead)
                      PopupMenuItem(
                        value: 'mark_read',
                        child: Row(
                          children: [
                            Icon(Icons.mark_email_read, size: 16),
                            SizedBox(width: 8),
                            Text('Mark as read'),
                          ],
                        ),
                      ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 16, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                  icon: Icon(
                    Icons.more_vert,
                    size: 16,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';

    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }
}

// Notification Detail Bottom Sheet
class NotificationDetailSheet extends StatelessWidget {
  final AdminNotification notification;

  const NotificationDetailSheet({Key? key, required this.notification})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getNotificationColor(
                        notification.type,
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      _getNotificationIcon(notification.type),
                      size: 24,
                      color: _getNotificationColor(notification.type),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notification.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          _formatDetailedDate(notification.timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Message
              Text(
                'Message',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  notification.message,
                  style: TextStyle(fontSize: 14, height: 1.4),
                ),
              ),
              SizedBox(height: 20),

              // Additional Data
              if (notification.data != null &&
                  notification.data!.isNotEmpty) ...[
                Text(
                  'Details',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: notification.data!.entries
                        .map(
                          (entry) => Padding(
                            padding: EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Text(
                                  '${_formatKey(entry.key)}: ',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    entry.value.toString(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                SizedBox(height: 20),
              ],

              // Action Buttons
              if (notification.actionRoute != null)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          // Navigate to the relevant screen
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Navigating to ${notification.actionRoute}',
                              ),
                            ),
                          );
                        },
                        child: Text('VIEW DETAILS'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _getNotificationColor(
                            notification.type,
                          ),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'order':
        return Colors.blue;
      case 'seller':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'system':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'order':
        return Icons.shopping_cart;
      case 'seller':
        return Icons.people;
      case 'warning':
        return Icons.warning;
      case 'system':
        return Icons.settings;
      default:
        return Icons.notifications;
    }
  }

  String _formatDetailedDate(DateTime timestamp) {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year} at ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
  }

  String _formatKey(String key) {
    return key
        .replaceAllMapped(RegExp(r'[A-Z]'), (match) => ' ${match.group(0)}')
        .toLowerCase()
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}
// import 'package:flutter/material.dart';
// import 'package:wood_service_admin/Notivicaion/notificaion_history.dart';
// import 'package:wood_service_admin/Notivicaion/notificaion_temp.dart';
// import 'package:wood_service_admin/Notivicaion/send_notification_tab.dart';

// class NotificationScreen extends StatefulWidget {
//   const NotificationScreen({super.key});

//   @override
//   _NotificationScreenState createState() => _NotificationScreenState();
// }

// class _NotificationScreenState extends State<NotificationScreen> {
//   int _selectedTab = 0; // 0: Send, 1: History, 2: Templates

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Notifications'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Column(
//         children: [
//           // Tab Bar
//           _buildTabBar(),
//           // Tab Content
//           Expanded(child: _buildTabContent()),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabBar() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
//       ),
//       child: Row(
//         children: [
//           _buildTab('Send Notification', 0),
//           _buildTab('History', 1),
//           _buildTab('Templates', 2),
//         ],
//       ),
//     );
//   }

//   Widget _buildTab(String title, int index) {
//     return Expanded(
//       child: TextButton(
//         onPressed: () {
//           setState(() {
//             _selectedTab = index;
//           });
//         },
//         style: TextButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           backgroundColor: _selectedTab == index
//               ? Colors.blue.withOpacity(0.1)
//               : Colors.transparent,
//         ),
//         child: Text(
//           title,
//           style: TextStyle(
//             color: _selectedTab == index ? Colors.blue : Colors.grey[600],
//             fontWeight: _selectedTab == index
//                 ? FontWeight.w600
//                 : FontWeight.normal,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTabContent() {
//     switch (_selectedTab) {
//       case 0:
//         return const SendNotificationTab();
//       case 1:
//         return const NotificationHistoryTab();
//       case 2:
//         return const NotificationTemplatesTab();
//       default:
//         return const SendNotificationTab();
//     }
//   }
// }
