import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/stat_card.dart';

class TodayOverviewSection extends StatelessWidget {
  final Map<String, dynamic> stats;

  const TodayOverviewSection({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today Overview',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Platform performance summary',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              StatMiniCard(
                icon: Icons.attach_money,
                title: 'Revenue',
                value: '\$${(stats['totalRevenue'] as num).toStringAsFixed(2)}',
                color: Colors.green,
              ),
              const SizedBox(width: 8),
              StatMiniCard(
                icon: Icons.shopping_cart,
                title: 'Active Orders',
                value: stats['totalOrders'].toString(),
                color: Colors.orange,
              ),
              const SizedBox(width: 8),
              StatMiniCard(
                icon: Icons.pending_actions,
                title: 'Pending',
                value: '${stats['pendingOrders']}',
                color: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
