import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/announcements_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/dashboard_header.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/platform_ads_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/product_type_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/quick_actions_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/recent_activity_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/seller_promotion_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/stats_overview_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/today_overview_section.dart';
import 'package:wood_service_admin/view_model/dashboard_provider.dart';

class DashboardHomeScreen extends StatefulWidget {
  const DashboardHomeScreen({super.key});

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load dashboard data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboardStats();
    });
  }

  /// Helper method to get stats from provider
  Map<String, dynamic> _getStats(DashboardProvider provider) {
    final stats = provider.dashboardStats;
    if (stats == null) {
      // Return default values if stats not loaded yet
      return {
        'totalRevenue': 0.0,
        'activeSellers': 0,
        'totalBuyers': 0,
        'totalOrders': 0,
        'totalProducts': 0,
        'pendingOrders': 0,
        'pendingSellers': 0,
        'customProducts': 0,
        'readyProducts': 0,
      };
    }

    return {
      'totalRevenue': stats.revenue.total,
      'activeSellers': stats.users.sellers,
      'totalBuyers': stats.users.buyers,
      'totalOrders': stats.orders.total,
      'totalProducts': stats.services.total,
      'pendingOrders': stats.orders.pending,
      'pendingSellers': 0, // Not available in API, keeping 0
      'customProducts': stats.services.customizeProducts,
      'readyProducts': stats.services.readyProducts,
    };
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
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DashboardProvider>().refresh();
            },
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          // Show loading only on initial load
          if (provider.isLoading && provider.dashboardStats == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // Show error only if no data exists
          if (provider.errorMessage != null &&
              provider.dashboardStats == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage ?? 'Error loading dashboard'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final stats = _getStats(provider);

          return RefreshIndicator(
            onRefresh: () => provider.refresh(),
            child: CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate([
                    const DashboardHeader(),
                    const SizedBox(height: 4),

                    // ! Buyer Seller Product Order
                    StatsOverviewSection(stats: stats),

                    // Today Overview Section // ! Revenue Overview Section
                    TodayOverviewSection(stats: stats),

                    // Product Type Summary
                    ProductTypeSection(stats: stats),
                    const SizedBox(height: 16),

                    // Recent Activity Section
                    RecentActivitySection(provider: provider),
                    const SizedBox(height: 16),

                    // Platform Ads Section
                    const PlatformAdsSection(),
                    const SizedBox(height: 14),

                    // Seller Promotion Section
                    const SellerPromotionSection(),
                    const SizedBox(height: 24),

                    // Announcements Section
                    const AnnouncementsSection(),
                    const SizedBox(height: 24),

                    // Quick Actions Card
                    const QuickActionsCard(),

                    const SizedBox(height: 20), // Bottom padding
                  ]),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:wood_service_admin/admin_new/custom_screen/create_announcement_screen.dart';
// import 'package:wood_service_admin/admin_new/custom_screen/create_promotion_screen.dart';
// import 'package:wood_service_admin/admin_new/custom_screen/reate_ad_screen.dart';
// import 'package:wood_service_admin/core/locator/service_locator.dart';
// import 'package:wood_service_admin/core/services/auth_service.dart';
// import 'package:wood_service_admin/data/models/dashboard_model.dart';
// import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_screen.dart';
// import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_screen.dart';
// import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_screen.dart';
// import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_management.dart';
// import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
// import 'package:wood_service_admin/view_model/dashboard_provider.dart';

// class DashboardHomeScreen extends StatefulWidget {
//   const DashboardHomeScreen({super.key});

//   @override
//   State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
// }

// class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
//   final AuthService _authService = locator<AuthService>();

//   @override
//   void initState() {
//     super.initState();

//     // Load dashboard data
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<DashboardProvider>().loadDashboardStats();
//     });
//   }

//   String _getGreeting() {
//     final admin = _authService.getCurrentAdmin();
//     final adminName = admin?.name ?? 'Admin';
//     final hour = DateTime.now().hour;
//     if (hour < 12) {
//       return 'Good Morning, $adminName';
//     } else if (hour < 17) {
//       return 'Good Afternoon, $adminName';
//     } else {
//       return 'Good Evening, $adminName';
//     }
//   }

//   // Helper method to get stats from provider
//   Map<String, dynamic> _getStats(DashboardProvider provider) {
//     final stats = provider.dashboardStats;
//     if (stats == null) {
//       // Return default values if stats not loaded yet
//       return {
//         'totalRevenue': 0.0,
//         'activeSellers': 0,
//         'totalBuyers': 0,
//         'totalOrders': 0,
//         'totalProducts': 0,
//         'pendingOrders': 0,
//         'pendingSellers': 0,
//         'customProducts': 0,
//         'readyProducts': 0,
//       };
//     }

//     return {
//       'totalRevenue': stats.revenue.total,
//       'activeSellers': stats.users.sellers,
//       'totalBuyers': stats.users.buyers,
//       'totalOrders': stats.orders.total,
//       'totalProducts': stats.services.total,
//       'pendingOrders': stats.orders.pending,
//       'pendingSellers': 0, // Not available in API, keeping 0
//       'customProducts': stats.services.customizeProducts,
//       'readyProducts': stats.services.readyProducts,
//     };
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//         title: const Text('Dashboard'),
//         centerTitle: true,
//         automaticallyImplyLeading: false,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () {
//               context.read<DashboardProvider>().refresh();
//             },
//           ),
//         ],
//       ),
//       body: Consumer<DashboardProvider>(
//         builder: (context, provider, child) {
//           // Show loading only on initial load
//           if (provider.isLoading && provider.dashboardStats == null) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           // Show error only if no data exists
//           if (provider.errorMessage != null &&
//               provider.dashboardStats == null) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(provider.errorMessage ?? 'Error loading dashboard'),
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () => provider.refresh(),
//                     child: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             );
//           }

//           final stats = _getStats(provider);

//           return RefreshIndicator(
//             onRefresh: () => provider.refresh(),
//             child: CustomScrollView(
//               slivers: [
//                 // Dashboard Content
//                 SliverList(
//                   delegate: SliverChildListDelegate([
//                     Padding(
//                       padding: const EdgeInsets.only(left: 16, right: 16),
//                       child: Text(
//                         _getGreeting(),
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 4),

//                     // Quick Stats Grid
//                     _buildStatsOverview(stats),

//                     buildWelcomeSection(stats),

//                     // Product Type Summary
//                     _buildProductTypeSection(stats),
//                     const SizedBox(height: 16),
//                     // Recent Activity Section
//                     _buildRecentActivitySection(provider),
//                     const SizedBox(height: 16),
//                     // After _buildProductTypeSection(), add:
//                     _buildPlatformAdsSection(),
//                     const SizedBox(height: 14),
//                     _buildSellerPromotionSection(),
//                     const SizedBox(height: 24),
//                     _buildAnnouncementsSection(),
//                     const SizedBox(height: 24),
//                     _buildQuickActionsCard(context),

//                     // Products Table
//                     // _buildProductsTable(),
//                     const SizedBox(height: 20), // Bottom padding
//                   ]),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget buildWelcomeSection(Map<String, dynamic> stats) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 18),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 14,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// Header (THIS MAKES IT FEEL PREMIUM)
//           Text(
//             'Today Overview',
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: Colors.grey.shade800,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Platform performance summary',
//             style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
//           ),

//           const SizedBox(height: 14),

//           /// Stats
//           Row(
//             children: [
//               StatMiniCard(
//                 icon: Icons.attach_money,
//                 title: 'Revenue',
//                 value: '\$${(stats['totalRevenue'] as num).toStringAsFixed(2)}',
//                 color: Colors.green,
//                 // highlight: true, // 👈 IMPORTANT
//               ),
//               const SizedBox(width: 8),
//               StatMiniCard(
//                 icon: Icons.shopping_cart,
//                 title: 'Active Orders',
//                 value: stats['totalOrders'].toString(),
//                 color: Colors.orange,
//               ),
//               const SizedBox(width: 8),
//               StatMiniCard(
//                 icon: Icons.pending_actions,
//                 title: 'Pending',
//                 value: '${stats['pendingOrders']}',
//                 color: Colors.red,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatsOverview(Map<String, dynamic> stats) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 30),
//       child: GridView.count(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         crossAxisCount: 2,
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//         childAspectRatio: 1.1,
//         children: [
//           _buildStatCard(
//             onClick: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => SellerManagementScreen(),
//                 ),
//               );
//             },
//             title: 'Total Sellers',
//             value: stats['activeSellers'].toString(),
//             subtitle: '${stats['pendingSellers']} pending',
//             color: Colors.blue,
//             icon: Icons.store_rounded,
//             trend: '+12 this month',
//           ),
//           _buildStatCard(
//             onClick: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => BuyerManagementScreen(),
//                 ),
//               );
//             },
//             title: 'Total Buyers',
//             value: stats['totalBuyers'].toString(),
//             subtitle: 'Marketplace users',
//             color: Colors.purple,
//             icon: Icons.people_rounded,
//             trend: '+45 this week',
//           ),
//           _buildStatCard(
//             onClick: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ProductManagementScreen(),
//                 ),
//               );
//             },
//             title: 'Total Products',
//             value: stats['totalProducts'].toString(),
//             subtitle: 'Listed items',
//             color: Colors.green,
//             icon: Icons.inventory_2_rounded,
//             trend: '+23 new',
//           ),
//           _buildStatCard(
//             onClick: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => OrderManagementScreen(),
//                 ),
//               );
//             },
//             title: 'Custom Orders',
//             value: stats['customProducts'].toString(),
//             subtitle: 'Special requests',
//             color: Colors.orange,
//             icon: Icons.design_services_rounded,
//             trend: '+8 pending',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     required String subtitle,
//     required Color color,
//     required IconData icon,
//     required String trend,
//     VoidCallback? onClick,
//   }) {
//     return GestureDetector(
//       onTap: onClick,
//       child: Container(
//         // onTap: onClick,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           border: Border.all(color: Colors.grey[100]!),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: color.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Icon(icon, color: color, size: 18),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.green.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       trend,
//                       style: const TextStyle(
//                         fontSize: 8,
//                         color: Colors.green,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     value,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey[600],
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     style: TextStyle(fontSize: 10, color: Colors.grey[500]),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProductTypeSection(Map<String, dynamic> stats) {
//     final readyProducts = stats['readyProducts'] as int;
//     final customProducts = stats['customProducts'] as int;
//     final total = readyProducts + customProducts;
//     final readyPercentage = total > 0
//         ? ((readyProducts / total) * 100).round()
//         : 0;
//     final customPercentage = total > 0
//         ? ((customProducts / total) * 100).round()
//         : 0;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Product Types',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildProductTypeCard(
//                   title: 'Ready Products',
//                   count: readyProducts,
//                   color: Colors.blue,
//                   percentage: readyPercentage,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _buildProductTypeCard(
//                   title: 'Custom Products',
//                   count: customProducts,
//                   color: Colors.orange,
//                   percentage: customPercentage,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentActivitySection(DashboardProvider provider) {
//     final recentActivity = provider.dashboardStats?.recentActivity;

//     if (recentActivity == null) {
//       return const SizedBox.shrink();
//     }

//     final recentOrders = recentActivity.orders.take(3).toList();
//     final recentUsers = recentActivity.users.take(5).toList();

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.history_rounded, color: Colors.blue, size: 20),
//                   const SizedBox(width: 8),
//                   const Text(
//                     'Recent Activity',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ],
//               ),
//               TextButton(
//                 onPressed: () {
//                   // Navigate to full activity page if needed
//                 },
//                 child: const Text(
//                   'View All',
//                   style: TextStyle(fontSize: 14, color: Colors.blue),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           // Recent Orders Section
//           if (recentOrders.isNotEmpty) ...[
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//                 border: Border.all(color: Colors.grey[100]!),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(6),
//                         decoration: BoxDecoration(
//                           color: Colors.orange.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Icon(
//                           Icons.shopping_cart_rounded,
//                           color: Colors.orange,
//                           size: 16,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       const Text(
//                         'Recent Orders',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   ...recentOrders.map((order) => _buildRecentOrderItem(order)),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//           ],

//           // Recent Users Section
//           if (recentUsers.isNotEmpty) ...[
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//                 border: Border.all(color: Colors.grey[100]!),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(6),
//                         decoration: BoxDecoration(
//                           color: Colors.purple.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Icon(
//                           Icons.people_rounded,
//                           color: Colors.purple,
//                           size: 16,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       const Text(
//                         'Recent Users',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   ...recentUsers.map((user) => _buildRecentUserItem(user)),
//                 ],
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentOrderItem(OrderModel order) {
//     final statusColor = _getOrderStatusColor(order.status);
//     final statusIcon = _getOrderStatusIcon(order.status);

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[50],
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[200]!),
//       ),
//       child: Row(
//         children: [
//           // Status Icon
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: statusColor.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(statusIcon, color: statusColor, size: 18),
//           ),
//           const SizedBox(width: 12),
//           // Order Info
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         order.serviceId.title,
//                         style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 6,
//                         vertical: 2,
//                       ),
//                       decoration: BoxDecoration(
//                         color: statusColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Text(
//                         order.status.toUpperCase(),
//                         style: TextStyle(
//                           fontSize: 9,
//                           color: statusColor,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.person_outline,
//                       size: 11,
//                       color: Colors.grey[600],
//                     ),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         '${order.buyerId.name} → ${order.sellerId.businessName ?? order.sellerId.name}',
//                         style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 2),
//                 Row(
//                   children: [
//                     Icon(Icons.attach_money, size: 11, color: Colors.green),
//                     const SizedBox(width: 4),
//                     Text(
//                       '\$${order.pricing.finalAmount.toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.green,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Icon(Icons.access_time, size: 11, color: Colors.grey[600]),
//                     const SizedBox(width: 4),
//                     Text(
//                       _formatRelativeTime(order.timeline.orderedAt),
//                       style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentUserItem(RecentUserModel user) {
//     final role = user.roles.isNotEmpty ? user.roles.first : 'user';
//     final roleColor = _getRoleColor(role);
//     final roleIcon = _getRoleIcon(role);

//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[50],
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[200]!),
//       ),
//       child: Row(
//         children: [
//           // Avatar
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: roleColor.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(roleIcon, color: roleColor, size: 20),
//           ),
//           const SizedBox(width: 12),
//           // User Info
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         user.name,
//                         style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 6,
//                         vertical: 2,
//                       ),
//                       decoration: BoxDecoration(
//                         color: roleColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Text(
//                         role.toUpperCase(),
//                         style: TextStyle(
//                           fontSize: 9,
//                           color: roleColor,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.email_outlined,
//                       size: 11,
//                       color: Colors.grey[600],
//                     ),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         user.email,
//                         style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 2),
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.calendar_today,
//                       size: 11,
//                       color: Colors.grey[600],
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       'Joined ${_formatRelativeTime(user.createdAt)}',
//                       style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getOrderStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'accepted':
//         return Colors.blue;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData _getOrderStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.pending;
//       case 'accepted':
//         return Icons.thumb_up;
//       case 'cancelled':
//         return Icons.cancel;
//       default:
//         return Icons.shopping_cart;
//     }
//   }

//   Color _getRoleColor(String role) {
//     switch (role.toLowerCase()) {
//       case 'admin':
//         return Colors.red;
//       case 'seller':
//         return Colors.blue;
//       case 'buyer':
//         return Colors.purple;
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData _getRoleIcon(String role) {
//     switch (role.toLowerCase()) {
//       case 'admin':
//         return Icons.admin_panel_settings;
//       case 'seller':
//         return Icons.store;
//       case 'buyer':
//         return Icons.person;
//       default:
//         return Icons.person_outline;
//     }
//   }

//   String _formatRelativeTime(DateTime dateTime) {
//     final now = DateTime.now();
//     final difference = now.difference(dateTime);

//     if (difference.inDays > 7) {
//       return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
//     } else if (difference.inDays > 0) {
//       return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
//     } else if (difference.inHours > 0) {
//       return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
//     } else if (difference.inMinutes > 0) {
//       return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
//     } else {
//       return 'Just now';
//     }
//   }

//   Widget _buildProductTypeCard({
//     required String title,
//     required int count,
//     required Color color,
//     required int percentage,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//         border: Border.all(color: Colors.grey[100]!),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   title == 'Ready Products'
//                       ? Icons.inventory_2_rounded
//                       : Icons.design_services_rounded,
//                   color: color,
//                   size: 17,
//                 ),
//               ),
//               Text(
//                 '$percentage%',
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Text(
//             count.toString(),
//             style: const TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 13,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(2),
//             ),
//             child: FractionallySizedBox(
//               alignment: Alignment.centerLeft,
//               widthFactor: percentage / 100,
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: color,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class StatMiniCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final Color color;
//   final IconData icon;
//   final bool highlight;

//   const StatMiniCard({
//     super.key,
//     required this.title,
//     required this.value,
//     required this.color,
//     required this.icon,
//     this.highlight = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: highlight ? color.withOpacity(0.10) : color.withOpacity(0.05),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: color.withOpacity(highlight ? 0.30 : 0.15)),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Icon
//             Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.18),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, size: 18, color: color),
//             ),

//             const SizedBox(height: 10),

//             /// Value (slightly bigger)
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: highlight ? 15 : 14,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),

//             const SizedBox(height: 4),

//             /// Title
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey.shade700,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Widget _buildPlatformAdsSection() {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 24),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Platform Ads',
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//         ),
//         GridView.count(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           crossAxisCount: 2,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1,
//           children: [
//             _buildAdCard(
//               title: 'Active Ads',
//               count: '24',
//               color: Colors.blue,
//               icon: Icons.ads_click,
//               status: 'Running',
//             ),
//             _buildAdCard(
//               title: 'Total Impressions',
//               count: '12.5K',
//               color: Colors.purple,
//               icon: Icons.remove_red_eye,
//               status: '+15% this week',
//             ),
//             _buildAdCard(
//               title: 'Ad Revenue',
//               count: '\$2,450',
//               color: Colors.green,
//               icon: Icons.monetization_on,
//               status: 'Earned',
//             ),
//             _buildAdCard(
//               title: 'Pending Approval',
//               count: '8',
//               color: Colors.orange,
//               icon: Icons.pending,
//               status: 'Need review',
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }

// Widget _buildAdCard({
//   required String title,
//   required String count,
//   required Color color,
//   required IconData icon,
//   required String status,
// }) {
//   return Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(16),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.05),
//           blurRadius: 10,
//           offset: const Offset(0, 4),
//         ),
//       ],
//       border: Border.all(color: Colors.grey[100]!),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(4),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, color: color, size: 17),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           count,
//           style: TextStyle(
//             fontSize: 17,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 12,
//             color: Colors.grey[700],
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//           decoration: BoxDecoration(
//             color: status.contains('+')
//                 ? Colors.green.withOpacity(0.1)
//                 : status.contains('Need')
//                 ? Colors.orange.withOpacity(0.1)
//                 : Colors.blue.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Text(
//             status,
//             style: TextStyle(
//               fontSize: 10,
//               color: status.contains('+')
//                   ? Colors.green
//                   : status.contains('Need')
//                   ? Colors.orange
//                   : Colors.blue,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// Widget _buildSellerPromotionSection() {
//   final promotions = [
//     {
//       'seller': 'Furniture Master Co.',
//       'type': 'Featured',
//       'duration': '7 days left',
//       'status': 'Active',
//       'revenue': '\$450',
//     },
//     {
//       'seller': 'Woodcraft Studio',
//       'type': 'Top Seller',
//       'duration': '3 days left',
//       'status': 'Active',
//       'revenue': '\$320',
//     },
//     {
//       'seller': 'Modern Home Decor',
//       'type': 'Sponsored',
//       'duration': 'Expired',
//       'status': 'Inactive',
//       'revenue': '\$280',
//     },
//   ];

//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Seller Promotions',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             TextButton(
//               onPressed: () {},
//               child: const Text(
//                 'View All',
//                 style: TextStyle(fontSize: 14, color: Colors.blue),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         ...promotions.map((promo) {
//           return Card(
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               contentPadding: const EdgeInsets.all(16),
//               leading: CircleAvatar(
//                 backgroundColor: Colors.orange[50],
//                 child: const Icon(Icons.local_offer, color: Colors.orange),
//               ),
//               title: Text(
//                 promo['seller'].toString(),
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: 15,
//                 ),
//               ),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 4),
//                   Text(
//                     'Type: ${promo['type']}',
//                     style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     promo['duration'].toString(),
//                     style: TextStyle(fontSize: 11, color: Colors.grey[500]),
//                   ),
//                 ],
//               ),
//               trailing: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     promo['revenue'].toString(),
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.green,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: promo['status'] == 'Active'
//                           ? Colors.green.withOpacity(0.1)
//                           : Colors.red.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       promo['status'].toString(),
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: promo['status'] == 'Active'
//                             ? Colors.green
//                             : Colors.red,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }),
//       ],
//     ),
//   );
// }

// Widget _buildAnnouncementsSection() {
//   final announcements = [
//     {
//       'title': 'Platform Maintenance',
//       'date': 'Today, 10:00 AM',
//       'recipients': 'All Users',
//       'type': 'Urgent',
//     },
//     {
//       'title': 'New Commission Policy',
//       'date': 'Yesterday, 3:00 PM',
//       'recipients': 'Sellers Only',
//       'type': 'Update',
//     },
//     {
//       'title': 'Special Discount Period',
//       'date': 'Mar 15, 2024',
//       'recipients': 'Buyers Only',
//       'type': 'Promotion',
//     },
//   ];

//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Recent Announcements',
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             TextButton(
//               onPressed: () {},
//               child: Text(
//                 'New Announcement',
//                 style: TextStyle(fontSize: 13, color: Colors.white),
//               ),
//               style: TextButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//         ...announcements.map((announcement) {
//           Color typeColor = Colors.blue;
//           if (announcement['type'] == 'Urgent') typeColor = Colors.red;
//           if (announcement['type'] == 'Promotion') typeColor = Colors.green;

//           return Card(
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               contentPadding: const EdgeInsets.all(10),
//               leading: Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: typeColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Icon(
//                   announcement['type'] == 'Urgent'
//                       ? Icons.warning
//                       : announcement['type'] == 'Promotion'
//                       ? Icons.local_offer
//                       : Icons.announcement,
//                   color: typeColor,
//                   size: 20,
//                 ),
//               ),
//               title: Text(
//                 announcement['title'].toString(),
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: 14,
//                 ),
//               ),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       Icon(Icons.people, size: 11, color: Colors.grey),
//                       const SizedBox(width: 4),
//                       Text(
//                         announcement['recipients'].toString(),
//                         style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                       ),
//                       const SizedBox(width: 6),
//                       Icon(Icons.access_time, size: 11, color: Colors.grey),
//                       const SizedBox(width: 4),
//                       Text(
//                         announcement['date'].toString(),
//                         style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               trailing: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: typeColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   announcement['type'].toString(),
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: typeColor,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ],
//     ),
//   );
// }

// // Update the Quick Actions Card in dashboard:
// Widget _buildQuickActionsCard(BuildContext context) {
//   return Card(
//     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//     elevation: 3,
//     child: Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.bolt_rounded, color: Colors.blue, size: 20),
//               const SizedBox(width: 8),
//               const Text(
//                 'Quick Actions',
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),

//           // First Row: 2 buttons
//           Row(
//             children: [
//               Expanded(
//                 child: _buildActionButton(
//                   icon: Icons.add_chart_rounded,
//                   label: 'Create Ad',
//                   color: Colors.blue,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CreateAdScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildActionButton(
//                   icon: Icons.local_offer_rounded,
//                   label: 'Add Promotion',
//                   color: Colors.orange,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CreatePromotionScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 12),

//           // Second Row: 2 buttons
//           Row(
//             children: [
//               Expanded(
//                 child: _buildActionButton(
//                   icon: Icons.announcement_rounded,
//                   label: 'New Announcement',
//                   color: Colors.purple,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CreateAnnouncementScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildActionButton(
//                   icon: Icons.settings_rounded,
//                   label: 'Settings',
//                   color: Colors.grey[700]!,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => AdminSettingsScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ),
//   );
// }

// // Enhanced Action Button Widget
// Widget _buildActionButton({
//   required IconData icon,
//   required String label,
//   required Color color,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: color.withOpacity(0.15)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: color, size: 22),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey[800],
//               fontWeight: FontWeight.w600,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     ),
//   );
// }
