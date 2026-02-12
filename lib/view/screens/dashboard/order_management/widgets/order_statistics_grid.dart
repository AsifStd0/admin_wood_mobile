import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_provider.dart';

class OrderStatisticsGrid extends StatelessWidget {
  final OrderManagementProvider provider;

  const OrderStatisticsGrid({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final counts = provider.counts;
    final totalOrders = counts.total;
    final pendingOrders = counts.pending;
    final completedOrders = counts.completed;

    // Calculate revenue from orders
    final orderList = provider.orders;
    final totalRevenue = orderList
        .where((o) => o.pricing.paymentMethod.isNotEmpty)
        .fold(0.0, (sum, order) => sum + order.pricing.finalAmount);
    final avgOrderValue = totalOrders > 0 ? totalRevenue / totalOrders : 0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _StatCard(
          title: 'Total Orders',
          value: totalOrders.toString(),
          icon: Icons.shopping_cart_outlined,
          color: Colors.blue,
          subtitle: 'All orders',
        ),
        _StatCard(
          title: 'Pending',
          value: pendingOrders.toString(),
          icon: Icons.pending_actions_outlined,
          color: Colors.orange,
          subtitle: totalOrders > 0
              ? '${(pendingOrders / totalOrders * 100).toStringAsFixed(0)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'Completed',
          value: completedOrders.toString(),
          icon: Icons.check_circle_outline,
          color: Colors.green,
          subtitle: totalOrders > 0
              ? '${(completedOrders / totalOrders * 100).toStringAsFixed(0)}% of total'
              : '0% of total',
        ),
        _StatCard(
          title: 'Revenue',
          value: '\$${totalRevenue.toStringAsFixed(0)}',
          icon: Icons.attach_money_outlined,
          color: Colors.purple,
          subtitle: 'Avg: \$${avgOrderValue.toStringAsFixed(0)} per order',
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
