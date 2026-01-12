// import 'package:flutter/material.dart';
// import 'package:wood_service_admin/view/screens/dashboard/dashboard_screen_widget.dart';
// import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
// import 'package:wood_service_admin/view/screens/payment_management/payment_management_screen.dart';
// import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
// import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
// import 'package:wood_service_admin/view/screens/user_management/user_management_screen.dart';
// import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

// class DashboardScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'Dashboard',
//         actions: [
//           IconButton(
//             onPressed: () {
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (_) {
//                     return AdminSettingsScreen();
//                   },
//                 ),
//               );
//             },
//             icon: Icon(Icons.settings),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               _buildWelcomeSection(context),

//               SizedBox(height: 20),
//               // Statistics Grid
//               Expanded(child: _buildSimpleStatisticsGrid(context)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSimpleStatisticsGrid(BuildContext context) {
//     return GridView.count(
//       crossAxisCount: 2,
//       crossAxisSpacing: 12,
//       mainAxisSpacing: 12,
//       childAspectRatio: 1.0,
//       children: [
//         _buildSimpleStatCard(
//           context: context,
//           title: 'Revenue',
//           value: '\$45,670',
//           icon: Icons.attach_money,
//           color: Colors.green,
//           screen: PaymentManagementScreen(),
//         ),
//         _buildSimpleStatCard(
//           context: context,
//           title: 'Users',
//           value: '2,345',
//           icon: Icons.people,
//           color: Colors.blue,
//           screen: UserManagementScreen(),
//         ),
//         _buildSimpleStatCard(
//           context: context,
//           title: 'Orders',
//           value: '1,234',
//           icon: Icons.shopping_cart,
//           color: Colors.orange,
//           screen: OrderManagementScreen(),
//         ),
//         _buildSimpleStatCard(
//           context: context,
//           title: 'Products',
//           value: '567',
//           icon: Icons.inventory_2,
//           color: Colors.purple,
//           screen: ProductManagementScreen(),
//         ),
//       ],
//     );
//   }

//   Widget _buildWelcomeSection(BuildContext context) {
//     final currentTime = DateTime.now();
//     final hour = currentTime.hour;
//     String greeting = 'Good morning';

//     if (hour >= 12 && hour < 17) {
//       greeting = 'Good afternoon';
//     } else if (hour >= 17) {
//       greeting = 'Good evening';
//     }

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           stops: [0.0, 0.8],
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Color(0xFF667EEA).withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   '$greeting,',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.white.withOpacity(0.9),
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Admin! 👋',
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     height: 1.2,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Here\'s what\'s happening with your store today.',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white.withOpacity(0.8),
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.15),
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//                 width: 2,
//               ),
//             ),
//             child: Icon(Icons.analytics, color: Colors.white, size: 32),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSimpleStatCard({
//     required BuildContext context,
//     required String title,
//     required String value,
//     required IconData icon,
//     required Color color,
//     required Widget screen,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => screen),
//         );
//       },
//       child: Card(
//         elevation: 2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(icon, color: color, size: 24),
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 title,
//                 style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
