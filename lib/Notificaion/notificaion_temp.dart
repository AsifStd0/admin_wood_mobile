import 'package:flutter/material.dart';

class NotificationTemplatesTab extends StatelessWidget {
  const NotificationTemplatesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final templates = [
      {
        'name': 'Welcome Offer',
        'title': 'Welcome to FreshGrocer!',
        'message': 'Get 15% off on your first order. Use code: WELCOME15',
        'type': 'promotional',
        'audience': 'new_users',
      },
      {
        'name': 'Order Shipped',
        'title': 'Your order is on the way!',
        'message':
            'Great news! Your order #{order_id} has been shipped and will arrive soon.',
        'type': 'transactional',
        'audience': 'buyers',
      },
      {
        'name': 'Price Drop Alert',
        'title': 'Price dropped on your favorite items!',
        'message':
            'Prices have dropped on items in your wishlist. Shop now and save!',
        'type': 'promotional',
        'audience': 'buyers',
      },
      {
        'name': 'New Features',
        'title': 'New features available!',
        'message':
            'We\'ve added new features to make your shopping experience better.',
        'type': 'announcement',
        'audience': 'all',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: templates.length,
      itemBuilder: (context, index) {
        final template = templates[index];
        return _buildTemplateCard(template, context);
      },
    );
  }

  Widget _buildTemplateCard(
    Map<String, dynamic> template,
    BuildContext context,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    template['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'use',
                      child: Text('Use Template'),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit Template'),
                    ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                  onSelected: (value) {
                    if (value == 'use') {
                      _useTemplate(template, context);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              template['title'],
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              template['message'],
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    template['type'],
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    template['audience'],
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _useTemplate(Map<String, dynamic> template, BuildContext context) {
    // Navigate to send notification tab with template data
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Template "${template['name']}" loaded'),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
