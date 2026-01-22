import 'package:flutter/material.dart';
import 'package:wood_service_admin/admin_new/custom_screen/create_announcement_screen.dart';
import 'package:wood_service_admin/admin_new/custom_screen/create_promotion_screen.dart';
import 'package:wood_service_admin/admin_new/custom_screen/reate_ad_screen.dart';
import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/seller_management.dart';
import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
import 'package:wood_service_admin/view/screens/user_management/user_management_screen.dart';

class DashboardHomeScreen extends StatefulWidget {
  final Map<String, dynamic> stats;
  final String? username;

  const DashboardHomeScreen({super.key, required this.stats, this.username});

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen>
    with SingleTickerProviderStateMixin {
  // class _WelcomeDashboardCardState extends State<WelcomeDashboardCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _revenueAnim, _ordersAnim, _pendingAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _revenueAnim = Tween<double>(
      begin: 0,
      end: widget.stats['totalRevenue'] ?? 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _ordersAnim = Tween<double>(
      begin: 0,
      end: widget.stats['totalOrders'] ?? 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _pendingAnim = Tween<double>(
      begin: 0,
      end: widget.stats['pendingOrders'] ?? 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final Map<String, dynamic> _stats = {
    'totalRevenue': 45670,
    'activeSellers': 156,
    'totalBuyers': 892,
    'totalOrders': 1234,
    'totalProducts': 2345,
    'pendingOrders': 89,
    'pendingSellers': 24,
    'customProducts': 45,
    'readyProducts': 210,
  };

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning, ${widget.username ?? 'Admin'}';
    } else if (hour < 17) {
      return 'Good Afternoon, ${widget.username ?? 'Admin'}';
    } else {
      return 'Good Evening, ${widget.username ?? 'Admin'}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text('Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: CustomScrollView(
        slivers: [
          // Dashboard Content
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Text(
                  greeting,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Welcome Section

              // Quick Stats Grid
              _buildStatsOverview(),

              buildWelcomeSection(),

              // Product Type Summary
              _buildProductTypeSection(),
              const SizedBox(height: 16),
              // After _buildProductTypeSection(), add:
              _buildPlatformAdsSection(),
              const SizedBox(height: 14),
              _buildSellerPromotionSection(),
              const SizedBox(height: 24),
              _buildAnnouncementsSection(),
              const SizedBox(height: 24),
              _buildQuickActionsCard(context),

              // Products Table
              // _buildProductsTable(),
              const SizedBox(height: 20), // Bottom padding
            ]),
          ),
        ],
      ),
    );
  }

  Widget buildWelcomeSection() {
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
          /// Header (THIS MAKES IT FEEL PREMIUM)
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

          /// Stats
          Row(
            children: [
              StatMiniCard(
                icon: Icons.attach_money,
                title: 'Revenue',
                value: '\$${_stats['totalRevenue'].toStringAsFixed(2)}',
                color: Colors.green,
                // highlight: true, // 👈 IMPORTANT
              ),
              const SizedBox(width: 8),
              StatMiniCard(
                icon: Icons.shopping_cart,
                title: 'Active Orders',
                value: _stats['totalOrders'].toString(),
                color: Colors.orange,
              ),
              const SizedBox(width: 8),
              StatMiniCard(
                icon: Icons.pending_actions,
                title: 'Pending',
                value: '${_stats['pendingOrders']}',
                color: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.1,
        children: [
          _buildStatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SellerManagementScreen(),
                ),
              );
            },
            title: 'Total Sellers',
            value: _stats['activeSellers'].toString(),
            subtitle: '${_stats['pendingSellers']} pending',
            color: Colors.blue,
            icon: Icons.store_rounded,
            trend: '+12 this month',
          ),
          _buildStatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BuyerManagementScreen(),
                ),
              );
            },
            title: 'Total Buyers',
            value: _stats['totalBuyers'].toString(),
            subtitle: 'Marketplace users',
            color: Colors.purple,
            icon: Icons.people_rounded,
            trend: '+45 this week',
          ),
          _buildStatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductManagementScreen(),
                ),
              );
            },
            title: 'Total Products',
            value: _stats['totalProducts'].toString(),
            subtitle: 'Listed items',
            color: Colors.green,
            icon: Icons.inventory_2_rounded,
            trend: '+23 new',
          ),
          _buildStatCard(
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderManagementScreen(),
                ),
              );
            },
            title: 'Custom Orders',
            value: _stats['customProducts'].toString(),
            subtitle: 'Special requests',
            color: Colors.orange,
            icon: Icons.design_services_rounded,
            trend: '+8 pending',
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required IconData icon,
    required String trend,
    VoidCallback? onClick,
  }) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        // onTap: onClick,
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
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 18),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      trend,
                      style: const TextStyle(
                        fontSize: 8,
                        color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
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
        ),
      ),
    );
  }

  Widget _buildProductTypeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Product Types',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildProductTypeCard(
                  title: 'Ready Products',
                  count: _stats['readyProducts'],
                  color: Colors.blue,
                  percentage: 85,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildProductTypeCard(
                  title: 'Custom Products',
                  count: _stats['customProducts'],
                  color: Colors.orange,
                  percentage: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductTypeCard({
    required String title,
    required int count,
    required Color color,
    required int percentage,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  title == 'Ready Products'
                      ? Icons.inventory_2_rounded
                      : Icons.design_services_rounded,
                  color: color,
                  size: 17,
                ),
              ),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatMiniCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;
  final bool highlight;

  const StatMiniCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: highlight ? color.withOpacity(0.10) : color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(highlight ? 0.30 : 0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Icon
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.18),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: color),
            ),

            const SizedBox(height: 10),

            /// Value (slightly bigger)
            Text(
              value,
              style: TextStyle(
                fontSize: highlight ? 15 : 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),

            const SizedBox(height: 4),

            /// Title
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildPlatformAdsSection() {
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
            _buildAdCard(
              title: 'Active Ads',
              count: '24',
              color: Colors.blue,
              icon: Icons.ads_click,
              status: 'Running',
            ),
            _buildAdCard(
              title: 'Total Impressions',
              count: '12.5K',
              color: Colors.purple,
              icon: Icons.remove_red_eye,
              status: '+15% this week',
            ),
            _buildAdCard(
              title: 'Ad Revenue',
              count: '\$2,450',
              color: Colors.green,
              icon: Icons.monetization_on,
              status: 'Earned',
            ),
            _buildAdCard(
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

Widget _buildAdCard({
  required String title,
  required String count,
  required Color color,
  required IconData icon,
  required String status,
}) {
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

Widget _buildSellerPromotionSection() {
  final promotions = [
    {
      'seller': 'Furniture Master Co.',
      'type': 'Featured',
      'duration': '7 days left',
      'status': 'Active',
      'revenue': '\$450',
    },
    {
      'seller': 'Woodcraft Studio',
      'type': 'Top Seller',
      'duration': '3 days left',
      'status': 'Active',
      'revenue': '\$320',
    },
    {
      'seller': 'Modern Home Decor',
      'type': 'Sponsored',
      'duration': 'Expired',
      'status': 'Inactive',
      'revenue': '\$280',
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
              'Seller Promotions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'View All',
                style: TextStyle(fontSize: 14, color: Colors.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...promotions.map((promo) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: Colors.orange[50],
                child: const Icon(Icons.local_offer, color: Colors.orange),
              ),
              title: Text(
                promo['seller'].toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    'Type: ${promo['type']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    promo['duration'].toString(),
                    style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                  ),
                ],
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    promo['revenue'].toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: promo['status'] == 'Active'
                          ? Colors.green.withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      promo['status'].toString(),
                      style: TextStyle(
                        fontSize: 10,
                        color: promo['status'] == 'Active'
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    ),
  );
}

Widget _buildAnnouncementsSection() {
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

// Update the Quick Actions Card in dashboard:
Widget _buildQuickActionsCard(BuildContext context) {
  return Card(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 3,
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bolt_rounded, color: Colors.blue, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // First Row: 2 buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.add_chart_rounded,
                  label: 'Create Ad',
                  color: Colors.blue,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateAdScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.local_offer_rounded,
                  label: 'Add Promotion',
                  color: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreatePromotionScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Second Row: 2 buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.announcement_rounded,
                  label: 'New Announcement',
                  color: Colors.purple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateAnnouncementScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.settings_rounded,
                  label: 'Settings',
                  color: Colors.grey[700]!,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminSettingsScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

// Enhanced Action Button Widget
Widget _buildActionButton({
  required IconData icon,
  required String label,
  required Color color,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[800],
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
