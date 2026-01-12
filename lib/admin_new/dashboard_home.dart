import 'package:flutter/material.dart';
import 'package:wood_service_admin/Notificaion/notificaion_screen.dart';

class DashboardHomeScreen extends StatefulWidget {
  const DashboardHomeScreen({super.key});

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
  // Sample data - replace with your actual data
  final Map<String, dynamic> _stats = {
    'totalRevenue': 45670,
    'activeSellers': 156,
    'totalBuyers': 892,
    'totalOrders': 1234,
    'totalProducts': 2345,
    'pendingOrders': 89,
    'pendingSellers': 24,
  };

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'icon': Icons.store_rounded,
      'title': 'New seller registered: WoodCraft Co.',
      'time': '5 min ago',
      'color': Colors.blue,
      'type': 'seller',
    },
    {
      'icon': Icons.shopping_cart_rounded,
      'title': 'New order #1234 received',
      'time': '12 min ago',
      'color': Colors.green,
      'type': 'order',
    },
    {
      'icon': Icons.warning_rounded,
      'title': 'Product "Oak Table" reported',
      'time': '25 min ago',
      'color': Colors.orange,
      'type': 'product',
    },
    {
      'icon': Icons.payment_rounded,
      'title': 'Payment of \$250 processed',
      'time': '1 hour ago',
      'color': Colors.purple,
      'type': 'payment',
    },
    {
      'icon': Icons.people_rounded,
      'title': 'New buyer registered: John Doe',
      'time': '2 hours ago',
      'color': Colors.teal,
      'type': 'buyer',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Dashboard Content
          SliverList(
            delegate: SliverChildListDelegate([
              // Welcome Section
              _buildWelcomeSection(),
              const SizedBox(height: 20),

              // Quick Stats Grid
              _buildQuickStatsGrid(),
              const SizedBox(height: 24),

              // Charts & Analytics Section
              _buildAnalyticsSection(),
              const SizedBox(height: 24),

              // Recent Activities
              _buildRecentActivities(),

              const SizedBox(height: 80), // Bottom padding
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    final hour = DateTime.now().hour;
    String greeting = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.shade600, Colors.purple.shade600],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$greeting, Admin! 👋',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Here\'s what\'s happening with your marketplace today',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_stats['totalOrders']} orders today',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.analytics_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
        children: [
          _buildStatCard(
            title: 'Total Revenue',
            value: '\$${_stats['totalRevenue'].toString()}',
            subtitle: '+12% from last month',
            color: Colors.green,
            icon: Icons.attach_money_rounded,
            onTap: () {
              // Navigate to revenue analytics
            },
          ),
          _buildStatCard(
            title: 'Active Sellers',
            value: _stats['activeSellers'].toString(),
            subtitle: '${_stats['pendingSellers']} pending approval',
            color: Colors.blue,
            icon: Icons.store_rounded,
            onTap: () {
              // Navigate to seller management
            },
          ),
          _buildStatCard(
            title: 'Total Buyers',
            value: _stats['totalBuyers'].toString(),
            subtitle: '+45 this week',
            color: Colors.orange,
            icon: Icons.people_rounded,
            onTap: () {
              // Navigate to buyer management
            },
          ),
          _buildStatCard(
            title: 'Pending Orders',
            value: _stats['pendingOrders'].toString(),
            subtitle: 'Need immediate attention',
            color: Colors.red,
            icon: Icons.pending_actions_rounded,
            onTap: () {
              // Navigate to order management
            },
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
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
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
                  Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
                ],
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
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      color: color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalyticsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Performance Analytics',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildAnalyticsCard(
                  title: 'Order Growth',
                  value: '+23%',
                  subtitle: 'This month',
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildAnalyticsCard(
                  title: 'User Growth',
                  value: '+15%',
                  subtitle: 'This month',
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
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
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(fontSize: 10, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivities() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activities',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {
                  // View all activities
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: Colors.blue[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ..._recentActivities.map(
            (activity) => _buildActivityItem(
              icon: activity['icon'] as IconData,
              title: activity['title'] as String,
              time: activity['time'] as String,
              color: activity['color'] as Color,
              type: activity['type'] as String,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String time,
    required Color color,
    required String type,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              type.toUpperCase(),
              style: TextStyle(
                fontSize: 9,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:wood_service_admin/Notivicaion/notificaion_screen.dart';

// class DashboardHomeScreen extends StatelessWidget {
//   const DashboardHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Admin Dashboard'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.notifications_rounded),
//             onPressed: () {
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (_) {
//                     return NotificationScreen();
//                   },
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Welcome Section
//             _buildWelcomeSection(),
//             const SizedBox(height: 24),

//             // Quick Stats
//             _buildQuickStats(),
//             const SizedBox(height: 24),

//             // Recent Activity
//             _buildRecentActivity(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildWelcomeSection() {
//     final hour = DateTime.now().hour;
//     String greeting = hour < 12
//         ? 'Good morning'
//         : hour < 17
//         ? 'Good afternoon'
//         : 'Good evening';

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Colors.blue.shade50, Colors.purple.shade50],
//         ),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   '$greeting, Admin! 👋',
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Manage your wood service marketplace efficiently',
//                   style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.blue.withOpacity(0.2),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.admin_panel_settings_rounded,
//               color: Colors.blue,
//               size: 32,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQuickStats() {
//     return GridView.count(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       crossAxisCount: 2,
//       crossAxisSpacing: 12,
//       mainAxisSpacing: 12,
//       childAspectRatio: 1,
//       children: [
//         _buildStatCard(
//           title: 'Total Revenue',
//           value: '\$45,670',
//           subtitle: '+12% growth',
//           color: Colors.green,
//           icon: Icons.attach_money_rounded,
//         ),
//         _buildStatCard(
//           title: 'Active Sellers',
//           value: '156',
//           subtitle: '24 pending',
//           color: Colors.blue,
//           icon: Icons.store_rounded,
//         ),
//         _buildStatCard(
//           title: 'Total Orders',
//           value: '1,234',
//           subtitle: '89 pending',
//           color: Colors.orange,
//           icon: Icons.shopping_cart_rounded,
//         ),
//         _buildStatCard(
//           title: 'Products',
//           value: '2,345',
//           subtitle: '67 pending',
//           color: Colors.purple,
//           icon: Icons.inventory_2_rounded,
//         ),
//       ],
//     );
//   }

//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     required String subtitle,
//     required Color color,
//     required IconData icon,
//   }) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, color: color, size: 20),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               value,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//             ),
//             const SizedBox(height: 2),
//             Text(subtitle, style: TextStyle(fontSize: 10, color: color)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRecentActivity() {
//     final activities = [
//       {
//         'icon': Icons.store_rounded,
//         'title': 'New seller registered',
//         'time': '5 min ago',
//         'color': Colors.blue,
//       },
//       {
//         'icon': Icons.shopping_cart_rounded,
//         'title': 'New order #1234',
//         'time': '12 min ago',
//         'color': Colors.green,
//       },
//       {
//         'icon': Icons.warning_rounded,
//         'title': 'Product reported',
//         'time': '25 min ago',
//         'color': Colors.orange,
//       },
//       {
//         'icon': Icons.payment_rounded,
//         'title': 'Payment processed',
//         'time': '1 hour ago',
//         'color': Colors.purple,
//       },
//     ];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Recent Activity',
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 16),
//         ...activities.map(
//           (activity) => _buildActivityItem(
//             icon: activity['icon'] as IconData,
//             title: activity['title'] as String,
//             time: activity['time'] as String,
//             color: activity['color'] as Color,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildActivityItem({
//     required IconData icon,
//     required String title,
//     required String time,
//     required Color color,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey[200]!),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(6),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: Icon(icon, size: 16, color: color),
//           ),
//           const SizedBox(width: 12),
//           Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),
//           Text(time, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
//         ],
//       ),
//     );
//   }
// }
