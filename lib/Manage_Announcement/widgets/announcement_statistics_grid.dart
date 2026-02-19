import 'package:flutter/material.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucment_provider.dart';

class AnnouncementStatisticsGrid extends StatelessWidget {
  final AnnouncementProvider provider;

  const AnnouncementStatisticsGrid({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final stats = provider.stats;
    final totalAnnouncements = stats?.total ?? 0;
    final sentAnnouncements = stats?.sent ?? 0;
    // final draftAnnouncements = stats?.draft ?? 0;
    final totalDelivered = stats?.totalDelivered ?? 0;
    final readRate = stats?.readRate ?? 0.0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _StatCard(
          title: 'Total Announcements',
          value: totalAnnouncements.toString(),
          icon: Icons.announcement_outlined,
          color: Colors.blue,
          subtitle: 'All announcements',
        ),
        _StatCard(
          title: 'Sent',
          value: sentAnnouncements.toString(),
          icon: Icons.send_outlined,
          color: Colors.green,
          subtitle: totalAnnouncements > 0
              ? '${(sentAnnouncements / totalAnnouncements * 100).toStringAsFixed(0)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'totalDelivered',
          value: totalDelivered.toString(),
          icon: Icons.edit_outlined,
          color: Colors.orange,
          subtitle: totalAnnouncements > 0
              ? '${(totalDelivered / totalAnnouncements * 100).toStringAsFixed(0)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'Read Rate',
          value: '${readRate.toStringAsFixed(1)}%',
          icon: Icons.trending_up_outlined,
          color: Colors.purple,
          subtitle: '${stats?.totalRead ?? 0} read',
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String subtitle;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
