import 'package:flutter/material.dart';

class NotificationHistoryTab extends StatelessWidget {
  const NotificationHistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'Weekly Sale Started!',
        'message': 'Get 20% off on all fruits and vegetables',
        'audience': 'All Users',
        'sentDate': '2 hours ago',
        'status': 'sent',
        'recipients': '1,234',
        'type': 'promotional',
      },
      {
        'title': 'New Seller Guidelines',
        'message': 'Please review the updated seller guidelines',
        'audience': 'Sellers Only',
        'sentDate': '1 day ago',
        'status': 'sent',
        'recipients': '156',
        'type': 'announcement',
      },
      {
        'title': 'Order Delivery Update',
        'message': 'Delivery times extended due to weather',
        'audience': 'Buyers Only',
        'sentDate': '2 days ago',
        'status': 'sent',
        'recipients': '890',
        'type': 'alert',
      },
      {
        'title': 'Payment System Maintenance',
        'message': 'Scheduled maintenance tonight 2-4 AM',
        'audience': 'All Users',
        'sentDate': '3 days ago',
        'status': 'sent',
        'recipients': '2,100',
        'type': 'maintenance',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return _buildNotificationCard(notification);
      },
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    Color typeColor = Colors.blue;
    IconData typeIcon = Icons.notifications_rounded;

    switch (notification['type']) {
      case 'promotional':
        typeColor = Colors.green;
        typeIcon = Icons.local_offer_rounded;
        break;
      case 'announcement':
        typeColor = Colors.orange;
        typeIcon = Icons.announcement_rounded;
        break;
      case 'alert':
        typeColor = Colors.red;
        typeIcon = Icons.warning_rounded;
        break;
      case 'maintenance':
        typeColor = Colors.purple;
        typeIcon = Icons.engineering_rounded;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(typeIcon, size: 16, color: typeColor),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    notification['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    notification['status'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              notification['message'],
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.people_rounded, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  notification['audience'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const Spacer(),
                Icon(Icons.schedule_rounded, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  notification['sentDate'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(width: 12),
                Icon(Icons.person_rounded, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  notification['recipients'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
