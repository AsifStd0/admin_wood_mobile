import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_management_provider.dart';

class SellerStatisticsGrid extends StatelessWidget {
  final SellerManagementProvider provider;

  const SellerStatisticsGrid({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final counts = provider.counts;
    final totalSellers = counts?.total ?? 0;
    final verifiedSellers = counts?.verified ?? 0;
    final unverifiedSellers = counts?.unverified ?? 0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _StatCard(
          title: 'Total Sellers',
          value: totalSellers.toString(),
          icon: Icons.people_alt,
          color: Colors.blue,
        ),
        _StatCard(
          title: 'Verified',
          value: verifiedSellers.toString(),
          icon: Icons.verified,
          color: Colors.green,
        ),
        _StatCard(
          title: 'Unverified',
          value: unverifiedSellers.toString(),
          icon: Icons.pending,
          color: Colors.orange,
        ),
        _StatCard(
          title: 'Pending Review',
          value: unverifiedSellers.toString(),
          icon: Icons.warning,
          color: Colors.orange,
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

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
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
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
