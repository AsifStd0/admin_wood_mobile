// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';

// class PremiumDashboardScreen extends StatefulWidget {
//   const PremiumDashboardScreen({super.key});

//   @override
//   State<PremiumDashboardScreen> createState() => _PremiumDashboardScreenState();
// }

// class _PremiumDashboardScreenState extends State<PremiumDashboardScreen> {
//   // Sample business data
//   final List<ChartData> _revenueData = [
//     ChartData('Jan', 12000),
//     ChartData('Feb', 15000),
//     ChartData('Mar', 18000),
//     ChartData('Apr', 21000),
//     ChartData('May', 25000),
//     ChartData('Jun', 28000),
//     ChartData('Jul', 32000),
//     ChartData('Aug', 35000),
//     ChartData('Sep', 38000),
//     ChartData('Oct', 42000),
//     ChartData('Nov', 45000),
//     ChartData('Dec', 50000),
//   ];

//   final List<PieData> _categoryData = [
//     PieData('Furniture', 35, Colors.blue),
//     PieData('Kitchen', 25, Colors.green),
//     PieData('Outdoor', 20, Colors.orange),
//     PieData('Custom', 15, Colors.purple),
//     PieData('Others', 5, Colors.red),
//   ];

//   final List<ChartData> _ordersData = [
//     ChartData('Mon', 45),
//     ChartData('Tue', 52),
//     ChartData('Wed', 48),
//     ChartData('Thu', 60),
//     ChartData('Fri', 65),
//     ChartData('Sat', 70),
//     ChartData('Sun', 55),
//   ];

//   final List<TopSeller> _topSellers = [
//     TopSeller('WoodCraft Masters', '\$12,450', '+15%', Colors.green),
//     TopSeller('Premium Woods Co', '\$9,820', '+8%', Colors.green),
//     TopSeller('Artisan Furniture', '\$8,150', '-2%', Colors.red),
//     TopSeller('Modern Living', '\$7,300', '+12%', Colors.green),
//     TopSeller('Classic Designs', '\$6,850', '+5%', Colors.green),
//   ];

//   final List<Activity> _recentActivities = [
//     Activity(
//       title: 'New Premium Order',
//       description: 'Order #7852 - Custom Mahogany Table',
//       time: 'Just now',
//       icon: Icons.shopping_bag_rounded,
//       color: Colors.blue,
//       amount: '\$2,850',
//     ),
//     Activity(
//       title: 'Top Seller Achievement',
//       description: 'WoodCraft Masters reached Gold tier',
//       time: '15 min ago',
//       icon: Icons.workspace_premium_rounded,
//       color: Colors.amber,
//       amount: 'Gold',
//     ),
//     Activity(
//       title: 'New Custom Request',
//       description: 'Client requested bespoke dining set',
//       time: '30 min ago',
//       icon: Icons.design_services_rounded,
//       color: Colors.purple,
//       amount: '\$4,500',
//     ),
//     Activity(
//       title: 'Monthly Report Generated',
//       description: 'August revenue report available',
//       time: '1 hour ago',
//       icon: Icons.analytics_rounded,
//       color: Colors.green,
//       amount: '+24%',
//     ),
//     Activity(
//       title: 'Inventory Alert',
//       description: 'Oak wood stock running low',
//       time: '2 hours ago',
//       icon: Icons.inventory_rounded,
//       color: Colors.orange,
//       amount: 'Reorder',
//     ),
//   ];

//   int _selectedTimeframe = 0; // 0: Daily, 1: Weekly, 2: Monthly

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Premium Dashboard'),
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         elevation: 0,
//         foregroundColor: Colors.black,
//         centerTitle: true,
//       ),
//       body: CustomScrollView(
//         slivers: [
//           SliverList(
//             delegate: SliverChildListDelegate([
//               // KPI Metrics
//               const SizedBox(height: 24),

//               _buildKpiSection(),
//               const SizedBox(height: 24),

//               // Revenue Chart Section
//               _buildRevenueChartSection(),
//               const SizedBox(height: 24),

//               // Analytics Cards Row
//               _buildAnalyticsRow(),
//               const SizedBox(height: 24),

//               // Recent Activities
//               _buildRecentActivitiesSection(),
//               const SizedBox(height: 24),

//               // Orders Trend Chart
//               _buildOrdersChartSection(),
//               const SizedBox(height: 80),
//             ]),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildKpiSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 5),
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildKpiCard(
//               title: 'Total Revenue',
//               value: '\$48,250',
//               subtitle: '+24% from last month',
//               icon: Icons.attach_money_rounded,
//               color: Colors.green,
//               trend: 'upward',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildKpiCard(
//               title: 'Active Orders',
//               value: '156',
//               subtitle: '12 high priority',
//               icon: Icons.shopping_bag_rounded,
//               color: Colors.blue,
//               trend: 'upward',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildKpiCard(
//               title: 'Customer Growth',
//               value: '+28%',
//               subtitle: '45 new this week',
//               icon: Icons.people_rounded,
//               color: Colors.purple,
//               trend: 'upward',
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildKpiCard({
//     required String title,
//     required String value,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required String trend,
//   }) {
//     return Container(
//       padding: const EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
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
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Icon(icon, color: color, size: 20),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: trend == 'upward'
//                       ? Colors.green.withOpacity(0.1)
//                       : Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       trend == 'upward'
//                           ? Icons.trending_up_rounded
//                           : Icons.trending_down_rounded,
//                       size: 14,
//                       color: trend == 'upward' ? Colors.green : Colors.red,
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       '24%',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: trend == 'upward' ? Colors.green : Colors.red,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             subtitle,
//             style: TextStyle(fontSize: 11, color: Colors.grey[500]),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRevenueChartSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 15,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Revenue Overview',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       'Monthly revenue trends',
//                       style: TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue[50],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(
//                         Icons.calendar_today_rounded,
//                         size: 14,
//                         color: Colors.blue,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         '2024',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.blue[800],
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             SizedBox(
//               height: 200,
//               child: SfCartesianChart(
//                 primaryXAxis: CategoryAxis(),
//                 primaryYAxis: NumericAxis(
//                   // numberFormat: '\$#',
//                 ),
//                 series: <CartesianSeries>[
//                   AreaSeries<ChartData, String>(
//                     dataSource: _revenueData,
//                     xValueMapper: (ChartData data, _) => data.month,
//                     yValueMapper: (ChartData data, _) => data.value,
//                     color: Colors.blue.withOpacity(0.3),
//                     borderColor: Colors.blue,
//                     borderWidth: 2,
//                     gradient: LinearGradient(
//                       colors: [
//                         Colors.blue.withOpacity(0.3),
//                         Colors.blue.withOpacity(0.1),
//                       ],
//                       stops: const [0.5, 1.0],
//                     ),
//                   ),
//                   LineSeries<ChartData, String>(
//                     dataSource: _revenueData,
//                     xValueMapper: (ChartData data, _) => data.month,
//                     yValueMapper: (ChartData data, _) => data.value,
//                     color: Colors.blue,
//                     width: 2,
//                     markerSettings: const MarkerSettings(
//                       isVisible: true,
//                       shape: DataMarkerType.circle,
//                       borderWidth: 2,
//                       borderColor: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildTimeframeButton('Daily', 0),
//                 _buildTimeframeButton('Weekly', 1),
//                 _buildTimeframeButton('Monthly', 2),
//                 _buildTimeframeButton('Yearly', 3),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTimeframeButton(String label, int index) {
//     bool isSelected = _selectedTimeframe == index;
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedTimeframe = index;
//         });
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.blue : Colors.transparent,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected ? Colors.blue : Colors.grey[300]!,
//           ),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             color: isSelected ? Colors.white : Colors.grey[700],
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildAnalyticsRow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildAnalyticsCard(
//               title: 'Avg Order Value',
//               value: '\$325',
//               icon: Icons.analytics_rounded,
//               color: Colors.purple,
//               change: '+12%',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnalyticsCard(
//               title: 'Conversion Rate',
//               value: '4.8%',
//               icon: Icons.trending_up_rounded,
//               color: Colors.green,
//               change: '+3.2%',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnalyticsCard(
//               title: 'Customer Satisfaction',
//               value: '94%',
//               icon: Icons.star_rounded,
//               color: Colors.amber,
//               change: '+2%',
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAnalyticsCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required Color color,
//     required String change,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: color, size: 24),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 11,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             change,
//             style: TextStyle(
//               fontSize: 10,
//               color: change.contains('+') ? Colors.green : Colors.red,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentActivitiesSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 15,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   'Recent Activities',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[50],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Text(
//                     'Live',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.green,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             ..._recentActivities.map(
//               (activity) => _buildActivityItem(activity),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActivityItem(Activity activity) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[50],
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[100]!),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: activity.color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(activity.icon, color: activity.color, size: 18),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   activity.title,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   activity.description,
//                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   activity.time,
//                   style: TextStyle(fontSize: 10, color: Colors.grey[500]),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: activity.color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               activity.amount,
//               style: TextStyle(
//                 fontSize: 12,
//                 color: activity.color,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildOrdersChartSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 15,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Weekly Orders Trend',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 12),
//             SizedBox(
//               height: 180,
//               child: SfCartesianChart(
//                 primaryXAxis: CategoryAxis(),
//                 primaryYAxis: NumericAxis(),
//                 series: <CartesianSeries>[
//                   ColumnSeries<ChartData, String>(
//                     dataSource: _ordersData,
//                     xValueMapper: (ChartData data, _) => data.month,
//                     yValueMapper: (ChartData data, _) => data.value,
//                     color: Colors.blue,
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(4),
//                       topRight: Radius.circular(4),
//                     ),
//                   ),
//                 ],
//                 tooltipBehavior: TooltipBehavior(enable: true),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 12,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.blue.withOpacity(0.3),
//                         blurRadius: 10,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: const Row(
//                     children: [
//                       Icon(
//                         Icons.download_rounded,
//                         color: Colors.white,
//                         size: 16,
//                       ),
//                       SizedBox(width: 8),
//                       Text(
//                         'Export Report',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Data Models
// class ChartData {
//   final String month;
//   final double value;

//   ChartData(this.month, this.value);
// }

// class PieData {
//   final String category;
//   final double percentage;
//   final Color color;

//   PieData(this.category, this.percentage, this.color);
// }

// class TopSeller {
//   final String name;
//   final String revenue;
//   final String change;
//   final Color changeColor;

//   TopSeller(this.name, this.revenue, this.change, this.changeColor);
// }

// class Activity {
//   final String title;
//   final String description;
//   final String time;
//   final IconData icon;
//   final Color color;
//   final String amount;

//   Activity({
//     required this.title,
//     required this.description,
//     required this.time,
//     required this.icon,
//     required this.color,
//     required this.amount,
//   });
// }
