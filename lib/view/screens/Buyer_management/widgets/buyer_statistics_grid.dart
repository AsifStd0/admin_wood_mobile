import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_provider.dart';

class BuyerStatisticsGrid extends StatelessWidget {
  final BuyerManagementProvider provider;

  const BuyerStatisticsGrid({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final counts = provider.counts;
    final totalBuyers = counts?.total ?? 0;
    final activeBuyers = counts?.active ?? 0;
    final inactiveBuyers = counts?.inactive ?? 0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _StatCard(
          title: 'Total Buyers',
          value: totalBuyers.toString(),
          icon: Icons.people_outline,
          color: Colors.blue,
          subtitle: 'All registered buyers',
        ),
        _StatCard(
          title: 'Active',
          value: activeBuyers.toString(),
          icon: Icons.person_outline,
          color: Colors.green,
          subtitle: totalBuyers > 0
              ? '${(activeBuyers / totalBuyers * 100).toStringAsFixed(1)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'Inactive',
          value: inactiveBuyers.toString(),
          icon: Icons.person_off_outlined,
          color: Colors.orange,
          subtitle: totalBuyers > 0
              ? '${(inactiveBuyers / totalBuyers * 100).toStringAsFixed(1)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'Blocked',
          value: inactiveBuyers.toString(),
          icon: Icons.block_flipped,
          color: Colors.red,
          subtitle: totalBuyers > 0
              ? '${(inactiveBuyers / totalBuyers * 100).toStringAsFixed(1)}% of total'
              : '0% of total',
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
              const SizedBox(width: 12),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
