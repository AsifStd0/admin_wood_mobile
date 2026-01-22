// import 'package:flutter/material.dart';

// class DashboardHomeScreen extends StatefulWidget {
//   final Map<String, dynamic> stats;
//   final String? username;

//   const DashboardHomeScreen({super.key, required this.stats, this.username});

//   @override
//   State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
// }

// class _DashboardHomeScreenState extends State<DashboardHomeScreen>
//     with SingleTickerProviderStateMixin {
//   // class _WelcomeDashboardCardState extends State<WelcomeDashboardCard> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _revenueAnim, _ordersAnim, _pendingAnim;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );

//     _revenueAnim = Tween<double>(
//       begin: 0,
//       end: widget.stats['totalRevenue'] ?? 0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
//     _ordersAnim = Tween<double>(
//       begin: 0,
//       end: widget.stats['totalOrders'] ?? 0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
//     _pendingAnim = Tween<double>(
//       begin: 0,
//       end: widget.stats['pendingOrders'] ?? 0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   final Map<String, dynamic> _stats = {
//     'totalRevenue': 45670,
//     'activeSellers': 156,
//     'totalBuyers': 892,
//     'totalOrders': 1234,
//     'totalProducts': 2345,
//     'pendingOrders': 89,
//     'pendingSellers': 24,
//     'customProducts': 45,
//     'readyProducts': 210,
//   };

//   final List<Map<String, dynamic>> _topProducts = [
//     {
//       'name': 'Wooden Dining Table',
//       'type': 'Ready',
//       'category': 'Tables',
//       'stock': 15,
//       'price': 2500,
//       'status': 'Active',
//       'location': 'Internal',
//     },
//     {
//       'name': 'Modern Custom Sofa',
//       'type': 'Custom',
//       'category': 'Sofa',
//       'stock': 'Custom',
//       'price': 'From 8,000',
//       'status': 'Active',
//       'location': 'Internal',
//       'isAd': true,
//     },
//     {
//       'name': 'Outdoor Pergola',
//       'type': 'Ready',
//       'category': 'Outdoor',
//       'stock': 0,
//       'price': 12000,
//       'status': 'Out of Stock',
//       'location': 'External',
//     },
//     {
//       'name': 'Kitchen Cabinet Set',
//       'type': 'Ready',
//       'category': 'Kitchen',
//       'stock': 8,
//       'price': 4500,
//       'status': 'Active',
//       'location': 'Internal',
//     },
//   ];

//   final List<String> _statuses = [
//     'All',
//     'Active',
//     'Pending',
//     'Draft',
//     'Cancelled',
//   ];
//   String get greeting {
//     final hour = DateTime.now().hour;
//     if (hour < 12) {
//       return 'Good Morning, ${widget.username ?? 'Admin'}';
//     } else if (hour < 17) {
//       return 'Good Afternoon, ${widget.username ?? 'Admin'}';
//     } else {
//       return 'Good Evening, ${widget.username ?? 'Admin'}';
//     }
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
//       ),
//       body: CustomScrollView(
//         slivers: [
//           // Dashboard Content
//           SliverList(
//             delegate: SliverChildListDelegate([
//               Padding(
//                 padding: const EdgeInsets.only(left: 16, right: 16),
//                 child: Text(
//                   greeting,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 4),

//               // Welcome Section

//               // Quick Stats Grid
//               _buildStatsOverview(),

//               buildWelcomeSection(),

//               // Product Type Summary
//               _buildProductTypeSection(),
//               const SizedBox(height: 24),
//               // In your build method, add one of these:
//               _buildRevenueChart(),
//               _buildCircularProgressStats(),
//               _buildMetricGrid(),

//               // Products Table Header
//               _buildProductsHeader(),
//               const SizedBox(height: 6),

//               // Category & Status Filters
//               _buildFilterSection(),
//               const SizedBox(height: 16),

//               // Products Table
//               _buildProductsTable(),

//               const SizedBox(height: 80), // Bottom padding
//             ]),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildWelcomeSection() {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 18),
//       padding: const EdgeInsets.all(16),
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
//           /// Greeting

//           /// Stats
//           Row(
//             children: [
//               StatMiniCard(
//                 icon: Icons.attach_money,
//                 title: 'Revenue',
//                 value: '\$${_stats['totalRevenue'].toStringAsFixed(2)}',
//                 color: Colors.green,
//               ),
//               const SizedBox(width: 8),
//               StatMiniCard(
//                 icon: Icons.shopping_cart,
//                 title: 'Active Orders',
//                 value: _stats['totalOrders'].toString(),
//                 color: Colors.orange,
//               ),
//               const SizedBox(width: 8),
//               StatMiniCard(
//                 icon: Icons.pending_actions,
//                 title: 'Pending',
//                 value: '${_stats['pendingOrders']}',
//                 color: Colors.red,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatsOverview() {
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
//             onClick: () {},
//             title: 'Total Sellers',
//             value: _stats['activeSellers'].toString(),
//             subtitle: '${_stats['pendingSellers']} pending',
//             color: Colors.blue,
//             icon: Icons.store_rounded,
//             trend: '+12 this month',
//           ),
//           _buildStatCard(
//             onClick: () {},
//             title: 'Total Buyers',
//             value: _stats['totalBuyers'].toString(),
//             subtitle: 'Marketplace users',
//             color: Colors.purple,
//             icon: Icons.people_rounded,
//             trend: '+45 this week',
//           ),
//           _buildStatCard(
//             onClick: () {},
//             title: 'Total Products',
//             value: _stats['totalProducts'].toString(),
//             subtitle: 'Listed items',
//             color: Colors.green,
//             icon: Icons.inventory_2_rounded,
//             trend: '+23 new',
//           ),
//           _buildStatCard(
//             onClick: () {},
//             title: 'Custom Orders',
//             value: _stats['customProducts'].toString(),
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

//   Widget _buildProductTypeSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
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
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildProductTypeCard(
//                   title: 'Ready Products',
//                   count: _stats['readyProducts'],
//                   color: Colors.blue,
//                   percentage: 85,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _buildProductTypeCard(
//                   title: 'Custom Products',
//                   count: _stats['customProducts'],
//                   color: Colors.orange,
//                   percentage: 15,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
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
//                   size: 20,
//                 ),
//               ),
//               Text(
//                 '$percentage%',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 30),
//           Text(
//             count.toString(),
//             style: const TextStyle(
//               fontSize: 20,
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

//   Widget _buildProductsHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const Text(
//             'Products Overview',
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFilterSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: SizedBox(
//         height: 40,
//         child: ListView.separated(
//           scrollDirection: Axis.horizontal,
//           itemCount: _statuses.length,
//           separatorBuilder: (context, index) => const SizedBox(width: 8),
//           itemBuilder: (context, index) {
//             final status = _statuses[index];
//             bool isSelected = status == 'All'; // Or use your selection logic

//             return FilterChip(
//               label: Text(
//                 status,
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: isSelected ? Colors.blue : Colors.grey[700],
//                 ),
//               ),
//               selected: isSelected,
//               onSelected: (selected) {
//                 // Handle status filter selection
//                 setState(() {
//                   // Update selection logic here
//                 });
//               },
//               backgroundColor: isSelected ? Colors.blue[50] : Colors.grey[50],
//               selectedColor: Colors.blue[50],
//               labelStyle: TextStyle(
//                 color: isSelected ? Colors.blue : Colors.grey[700],
//                 fontWeight: FontWeight.w500,
//               ),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 side: BorderSide(
//                   color: isSelected ? Colors.blue : Colors.grey[300]!,
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // Table Rows with Horizontal Scrolling
//   _buildProductsTable() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           border: Border.all(color: Colors.grey[100]!),
//         ),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: ConstrainedBox(
//             constraints: BoxConstraints(
//               minWidth: MediaQuery.of(context).size.width - 32,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Table Header - Fixed Width
//                 Container(
//                   width: 1000, // Fixed width for all columns
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 16,
//                   ),
//                   decoration: BoxDecoration(
//                     border: Border(
//                       bottom: BorderSide(color: Colors.grey[200]!),
//                     ),
//                   ),
//                   child: const Row(
//                     children: [
//                       SizedBox(
//                         width: 250,
//                         child: Text(
//                           'Product',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 100,
//                         child: Text(
//                           'Type',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 100,
//                         child: Text(
//                           'Category',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 100,
//                         child: Text(
//                           'Stock',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 120,
//                         child: Text(
//                           'Price',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 100,
//                         child: Text(
//                           'Status',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: 150,
//                         child: Text(
//                           'Actions',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Table Rows - Fixed Width
//                 ..._topProducts.map((product) {
//                   return Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 6,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(color: Colors.grey[100]!),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         SizedBox(
//                           width: 250,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 product['name'],
//                                 style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               const SizedBox(height: 2),
//                               Text(
//                                 product['location'],
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.grey[500],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           width: 100,
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 4,
//                             ),
//                             decoration: BoxDecoration(
//                               color: product['type'] == 'Custom'
//                                   ? Colors.orange[50]
//                                   : Colors.blue[50],
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Text(
//                               product['type'],
//                               style: TextStyle(
//                                 fontSize: 11,
//                                 color: product['type'] == 'Custom'
//                                     ? Colors.orange[600]
//                                     : Colors.blue[600],
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           width: 100,
//                           child: Text(
//                             product['category'],
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[700],
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           width: 100,
//                           child: product['stock'] == 'Custom'
//                               ? Text(
//                                   'Custom',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.orange[600],
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 )
//                               : Row(
//                                   children: [
//                                     Icon(
//                                       product['stock'] == 0
//                                           ? Icons.cancel_outlined
//                                           : Icons.check_circle_outline,
//                                       size: 14,
//                                       color: product['stock'] == 0
//                                           ? Colors.red
//                                           : Colors.green,
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Text(
//                                       product['stock'].toString(),
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: product['stock'] == 0
//                                             ? Colors.red
//                                             : Colors.green,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                         ),
//                         SizedBox(
//                           width: 120,
//                           child: Text(
//                             product['price'] is String
//                                 ? product['price']
//                                 : '\$${product['price']}',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.black87,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           width: 100,
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 8,
//                                 height: 8,
//                                 decoration: BoxDecoration(
//                                   color: product['status'] == 'Active'
//                                       ? Colors.green
//                                       : product['status'] == 'Out of Stock'
//                                       ? Colors.red
//                                       : Colors.orange,
//                                   shape: BoxShape.circle,
//                                 ),
//                               ),
//                               const SizedBox(width: 6),
//                               Flexible(
//                                 child: Text(
//                                   product['status'],
//                                   style: TextStyle(
//                                     fontSize: 11,
//                                     color: product['status'] == 'Active'
//                                         ? Colors.green
//                                         : product['status'] == 'Out of Stock'
//                                         ? Colors.red
//                                         : Colors.orange,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                               if (product['isAd'] == true) ...[
//                                 const SizedBox(width: 4),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 4,
//                                     vertical: 2,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.blue[50],
//                                     borderRadius: BorderRadius.circular(4),
//                                     border: Border.all(
//                                       color: Colors.blue[100]!,
//                                     ),
//                                   ),
//                                   child: const Text(
//                                     'AD',
//                                     style: TextStyle(
//                                       fontSize: 8,
//                                       color: Colors.blue,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           width: 150,
//                           child: Row(
//                             children: [
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(
//                                   Icons.remove_red_eye_outlined,
//                                   size: 18,
//                                 ),
//                                 color: Colors.blue,
//                                 padding: EdgeInsets.zero,
//                                 constraints: const BoxConstraints(),
//                               ),
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(Icons.edit_outlined, size: 18),
//                                 color: Colors.green,
//                                 padding: EdgeInsets.zero,
//                                 constraints: const BoxConstraints(),
//                               ),
//                               if (product['stock'] == 0) ...[
//                                 IconButton(
//                                   onPressed: () {},
//                                   icon: const Icon(
//                                     Icons.inventory_outlined,
//                                     size: 18,
//                                   ),
//                                   color: Colors.orange,
//                                   padding: EdgeInsets.zero,
//                                   constraints: const BoxConstraints(),
//                                 ),
//                               ],
//                               if (product['type'] == 'Ready' &&
//                                   product['stock'] > 0) ...[
//                                 IconButton(
//                                   onPressed: () {},
//                                   icon: const Icon(
//                                     Icons.rocket_launch_outlined,
//                                     size: 18,
//                                   ),
//                                   color: Colors.purple,
//                                   padding: EdgeInsets.zero,
//                                   constraints: const BoxConstraints(),
//                                 ),
//                               ],
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),

//                 // Table Footer - Fixed Width
//                 Container(
//                   width: 1000,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 12,
//                   ),
//                   decoration: BoxDecoration(
//                     border: Border(top: BorderSide(color: Colors.grey[200]!)),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Showing 1 to ${_topProducts.length} of 189 products',
//                         style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                       ),
//                       Row(
//                         children: [
//                           IconButton(
//                             onPressed: () {},
//                             icon: const Icon(Icons.chevron_left_rounded),
//                             color: Colors.grey[600],
//                             iconSize: 20,
//                             padding: EdgeInsets.zero,
//                             constraints: const BoxConstraints(),
//                           ),
//                           const SizedBox(width: 8),
//                           IconButton(
//                             onPressed: () {},
//                             icon: const Icon(Icons.chevron_right_rounded),
//                             color: Colors.blue,
//                             iconSize: 20,
//                             padding: EdgeInsets.zero,
//                             constraints: const BoxConstraints(),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class StatMiniCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final Color color;
//   final IconData icon;

//   const StatMiniCard({
//     super.key,
//     required this.title,
//     required this.value,
//     required this.color,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.06),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: color.withOpacity(0.15)),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Icon
//             Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, size: 18, color: color),
//             ),

//             const SizedBox(height: 10),

//             /// Value
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 13,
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

// // Add this widget in your dashboard
// Widget _buildRevenueChart() {
//   return Card(
//     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//     child: Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Revenue Overview',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 6,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.shade50,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   'Last 7 days',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.blue,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             height: 150,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildChartBar(65, Colors.green, 'Mon'),
//                 _buildChartBar(85, Colors.green, 'Tue'),
//                 _buildChartBar(95, Colors.green, 'Wed'),
//                 _buildChartBar(75, Colors.green, 'Thu'),
//                 _buildChartBar(100, Colors.green, 'Fri'),
//                 _buildChartBar(90, Colors.green, 'Sat'),
//                 _buildChartBar(80, Colors.green, 'Sun'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _buildChartBar(double height, Color color, String label) {
//   return Column(
//     mainAxisAlignment: MainAxisAlignment.end,
//     children: [
//       Container(
//         width: 30,
//         height: height,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [color, color.withOpacity(0.7)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//           borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
//         ),
//       ),
//       const SizedBox(height: 8),
//       Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//     ],
//   );
// }

// // Enhanced StatMiniCard with mini chart
// class StatMiniCardWithChart extends StatelessWidget {
//   final String title;
//   final String value;
//   final Color color;
//   final IconData icon;
//   final List<double> trendData;

//   const StatMiniCardWithChart({
//     super.key,
//     required this.title,
//     required this.value,
//     required this.color,
//     required this.icon,
//     required this.trendData,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(16),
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
//           border: Border.all(color: Colors.grey.shade100),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Icon(icon, color: color, size: 20),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.green.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Row(
//                     children: [
//                       Icon(Icons.trending_up, size: 12, color: Colors.green),
//                       SizedBox(width: 4),
//                       Text(
//                         '+12%',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: Colors.green,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: Colors.grey.shade600,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 16),
//             SizedBox(
//               height: 30,
//               child: CustomPaint(
//                 painter: LineChartPainter(data: trendData, color: color),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class LineChartPainter extends CustomPainter {
//   final List<double> data;
//   final Color color;

//   LineChartPainter({required this.data, required this.color});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color.withOpacity(0.6)
//       ..strokeWidth = 2
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;

//     if (data.length < 2) return;

//     final xStep = size.width / (data.length - 1);
//     final maxValue = data.reduce((a, b) => a > b ? a : b);
//     final minValue = data.reduce((a, b) => a < b ? a : b);
//     final range = maxValue - minValue;

//     final path = Path();
//     for (int i = 0; i < data.length; i++) {
//       final x = i * xStep;
//       final y = size.height - ((data[i] - minValue) / range * size.height);

//       if (i == 0) {
//         path.moveTo(x, y);
//       } else {
//         path.lineTo(x, y);
//       }
//     }

//     canvas.drawPath(path, paint);

//     // Draw dots at data points
//     for (int i = 0; i < data.length; i++) {
//       final x = i * xStep;
//       final y = size.height - ((data[i] - minValue) / range * size.height);

//       canvas.drawCircle(Offset(x, y), 3, Paint()..color = color);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

// Widget _buildCircularProgressStats() {
//   return Card(
//     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//     child: Padding(
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildCircularProgressItem(
//               title: 'Order Completion',
//               value: 85,
//               color: Colors.green,
//               completed: 1234,
//               total: 1450,
//             ),
//           ),
//           Expanded(
//             child: _buildCircularProgressItem(
//               title: 'Product Approval',
//               value: 72,
//               color: Colors.orange,
//               completed: 2345,
//               total: 3250,
//             ),
//           ),
//           Expanded(
//             child: _buildCircularProgressItem(
//               title: 'Seller Verified',
//               value: 95,
//               color: Colors.blue,
//               completed: 156,
//               total: 164,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _buildCircularProgressItem({
//   required String title,
//   required int value,
//   required Color color,
//   required int completed,
//   required int total,
// }) {
//   return Column(
//     children: [
//       SizedBox(
//         width: 80,
//         height: 80,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             SizedBox(
//               width: 80,
//               height: 80,
//               child: CircularProgressIndicator(
//                 value: value / 100,
//                 strokeWidth: 8,
//                 backgroundColor: color.withOpacity(0.1),
//                 valueColor: AlwaysStoppedAnimation<Color>(color),
//               ),
//             ),
//             Text(
//               '$value%',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ],
//         ),
//       ),
//       const SizedBox(height: 12),
//       Text(
//         title,
//         style: const TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.w500,
//           color: Colors.grey,
//         ),
//       ),
//       const SizedBox(height: 4),
//       Text(
//         '$completed/$total',
//         style: const TextStyle(fontSize: 11, color: Colors.grey),
//       ),
//     ],
//   );
// }

// Widget _buildMetricGrid() {
//   return GridView.count(
//     shrinkWrap: true,
//     physics: const NeverScrollableScrollPhysics(),
//     padding: const EdgeInsets.all(16),
//     crossAxisCount: 2,
//     crossAxisSpacing: 16,
//     mainAxisSpacing: 16,
//     childAspectRatio: 0.8,
//     children: [
//       _buildMetricCard(
//         title: 'Conversion Rate',
//         value: '4.5%',
//         icon: Icons.trending_up,
//         color: Colors.green,
//         trend: '+0.8%',
//       ),
//       _buildMetricCard(
//         title: 'Avg Order Value',
//         value: '\$3,700',
//         icon: Icons.attach_money,
//         color: Colors.blue,
//         trend: '+5.2%',
//       ),
//       _buildMetricCard(
//         title: 'Customer Satisfaction',
//         value: '4.8/5',
//         icon: Icons.star,
//         color: Colors.orange,
//         trend: '92%',
//       ),
//       _buildMetricCard(
//         title: 'Response Time',
//         value: '2.4h',
//         icon: Icons.access_time,
//         color: Colors.purple,
//         trend: '-0.5h',
//       ),
//     ],
//   );
// }

// Widget _buildMetricCard({
//   required String title,
//   required String value,
//   required IconData icon,
//   required Color color,
//   required String trend,
// }) {
//   return Container(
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
//     ),
//     child: Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: color, size: 20),
//           ),
//           const SizedBox(height: 16),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Colors.grey,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               color: trend.contains('+') || trend.contains('↑')
//                   ? Colors.green.withOpacity(0.1)
//                   : Colors.red.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   trend.contains('+') || trend.contains('↑')
//                       ? Icons.trending_up
//                       : Icons.trending_down,
//                   size: 12,
//                   color: trend.contains('+') || trend.contains('↑')
//                       ? Colors.green
//                       : Colors.red,
//                 ),
//                 const SizedBox(width: 4),
//                 Text(
//                   trend,
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: trend.contains('+') || trend.contains('↑')
//                         ? Colors.green
//                         : Colors.red,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
