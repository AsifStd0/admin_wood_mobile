import 'package:flutter/material.dart';

class PlatformAdsSection extends StatelessWidget {
  const PlatformAdsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Platform Ads',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
            children: [
              _AdCard(
                title: 'Active Ads',
                count: '24',
                color: Colors.blue,
                icon: Icons.ads_click,
                status: 'Running',
              ),
              _AdCard(
                title: 'Total Impressions',
                count: '12.5K',
                color: Colors.purple,
                icon: Icons.remove_red_eye,
                status: '+15% this week',
              ),
              _AdCard(
                title: 'Ad Revenue',
                count: '\$2,450',
                color: Colors.green,
                icon: Icons.monetization_on,
                status: 'Earned',
              ),
              _AdCard(
                title: 'Pending Approval',
                count: '8',
                color: Colors.orange,
                icon: Icons.pending,
                status: 'Need review',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdCard extends StatelessWidget {
  final String title;
  final String count;
  final Color color;
  final IconData icon;
  final String status;

  const _AdCard({
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
    required this.status,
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
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 17),
          ),
          const SizedBox(height: 12),
          Text(
            count,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: status.contains('+')
                  ? Colors.green.withOpacity(0.1)
                  : status.contains('Need')
                      ? Colors.orange.withOpacity(0.1)
                      : Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 10,
                color: status.contains('+')
                    ? Colors.green
                    : status.contains('Need')
                        ? Colors.orange
                        : Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
