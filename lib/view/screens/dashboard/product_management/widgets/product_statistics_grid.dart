import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';

class ProductStatisticsGrid extends StatelessWidget {
  final ProductManagementProvider provider;
  final List<Product> products;

  const ProductStatisticsGrid({
    super.key,
    required this.provider,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final counts = provider.counts;
    final totalProducts = counts?.total ?? 0;
    final activeProducts = counts?.active ?? 0;
    final inactiveProducts = counts?.inactive ?? 0;
    final lowStockProducts = products
        .where((p) => p.stock > 0 && p.stock <= 10)
        .length;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _StatCard(
          title: 'Total Products',
          value: totalProducts.toString(),
          icon: Icons.inventory_2_outlined,
          color: Colors.blue,
          subtitle: 'All customize products',
        ),
        _StatCard(
          title: 'Active',
          value: activeProducts.toString(),
          icon: Icons.check_circle_outline,
          color: Colors.green,
          subtitle: 'Active products',
        ),
        _StatCard(
          title: 'Inactive',
          value: inactiveProducts.toString(),
          icon: Icons.pause_circle_outline,
          color: Colors.orange,
          subtitle: 'Inactive products',
        ),
        _StatCard(
          title: 'Low Stock Alert',
          value: lowStockProducts.toString(),
          icon: Icons.inventory,
          color: Colors.amber.shade700,
          subtitle: lowStockProducts == 1
              ? 'Item needs restocking'
              : 'Items need restocking',
        ),
        // _StatCard(
        //   title: 'Low Stock',
        //   value: lowStockProducts.toString(),
        //   icon: Icons.warning_amber,
        //   color: Colors.red,
        //   subtitle: 'Needs restocking',
        // ),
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
      padding: const EdgeInsets.all(10),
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
              const SizedBox(width: 15),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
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
