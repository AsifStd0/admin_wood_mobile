import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_screen.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_screen.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_screen.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_management.dart';

class StatsOverviewSection extends StatelessWidget {
  final Map<String, dynamic> stats;

  const StatsOverviewSection({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.1,
        children: [
          _StatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SellerManagementScreen(),
                ),
              );
            },
            title: 'Total Sellers',
            value: stats['activeSellers'].toString(),
            subtitle: '${stats['pendingSellers']} pending',
            color: Colors.blue,
            icon: Icons.store_rounded,
          ),
          _StatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BuyerManagementScreen(),
                ),
              );
            },
            title: 'Total Buyers',
            value: stats['totalBuyers'].toString(),
            subtitle: 'Marketplace users',
            color: Colors.purple,
            icon: Icons.people_rounded,
          ),
          _StatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductManagementScreen(),
                ),
              );
            },
            title: 'Total Products',
            value: stats['totalProducts'].toString(),
            subtitle: 'Listed items',
            color: Colors.green,
            icon: Icons.inventory_2_rounded,
          ),
          _StatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderManagementScreen(),
                ),
              );
            },
            title: 'Custom Orders',
            value: stats['customProducts'].toString(),
            subtitle: 'Special requests',
            color: Colors.orange,
            icon: Icons.design_services_rounded,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback? onClick;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.icon,
    this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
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
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 22),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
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
        ),
      ),
    );
  }
}
