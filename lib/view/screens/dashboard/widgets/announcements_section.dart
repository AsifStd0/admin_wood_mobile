import 'package:flutter/material.dart';

class AnnouncementsSection extends StatelessWidget {
  const AnnouncementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = [
      {
        'title': 'Platform Maintenance',
        'date': 'Today, 10:00 AM',
        'recipients': 'All Users',
        'type': 'Urgent',
      },
      {
        'title': 'New Commission Policy',
        'date': 'Yesterday, 3:00 PM',
        'recipients': 'Sellers Only',
        'type': 'Update',
      },
      {
        'title': 'Special Discount Period',
        'date': 'Mar 15, 2024',
        'recipients': 'Buyers Only',
        'type': 'Promotion',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Announcements',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'New Announcement',
                  style: TextStyle(fontSize: 13, color: Colors.white),
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...announcements.map((announcement) {
            Color typeColor = Colors.blue;
            if (announcement['type'] == 'Urgent') typeColor = Colors.red;
            if (announcement['type'] == 'Promotion') typeColor = Colors.green;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    announcement['type'] == 'Urgent'
                        ? Icons.warning
                        : announcement['type'] == 'Promotion'
                            ? Icons.local_offer
                            : Icons.announcement,
                    color: typeColor,
                    size: 20,
                  ),
                ),
                title: Text(
                  announcement['title'].toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.people, size: 11, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          announcement['recipients'].toString(),
                          style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                        ),
                        const SizedBox(width: 6),
                        Icon(Icons.access_time, size: 11, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          announcement['date'].toString(),
                          style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    announcement['type'].toString(),
                    style: TextStyle(
                      fontSize: 10,
                      color: typeColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
