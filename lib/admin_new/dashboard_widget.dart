// // Enhanced StatMiniCard with mini chart
// import 'package:flutter/material.dart';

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
// // class DashboardHomeScreen extends StatefulWidget {
// //   final Map<String, dynamic> stats;
// //   final String? username;

// //   const DashboardHomeScreen({super.key, required this.stats, this.username});

// //   @override
// //   State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
// // }

// // class _DashboardHomeScreenState extends State<DashboardHomeScreen>
// //     with SingleTickerProviderStateMixin {
// //   // class _WelcomeDashboardCardState extends State<WelcomeDashboardCard> with SingleTickerProviderStateMixin {
// //   late AnimationController _controller;
// //   late Animation<double> _revenueAnim, _ordersAnim, _pendingAnim;

// //   @override
// //   void initState() {
// //     super.initState();

// //     _controller = AnimationController(
// //       duration: const Duration(milliseconds: 800),
// //       vsync: this,
// //     );


//   // Widget _buildStatsOverview() {
//   //   return Padding(
//   //     padding: const EdgeInsets.symmetric(horizontal: 20),
//   //     child: GridView.count(
//   //       shrinkWrap: true,
//   //       physics: const NeverScrollableScrollPhysics(),
//   //       crossAxisCount: 2,
//   //       crossAxisSpacing: 5,
//   //       mainAxisSpacing: 5,
//   //       childAspectRatio: 1.6, // wider stat cards, less overflow
//   //       children: [
//   //         _buildStatMiniCardAnimated(
//   //           title: 'Total Revenue',
//   //           valueAnim: _revenueAnim,
//   //           prefix: '\$',
//   //           icon: Icons.attach_money_rounded,
//   //           color: Colors.green,
//   //           decimals: 2,
//   //         ),
//   //         _buildStatMiniCardAnimated(
//   //           title: 'Active Orders',
//   //           valueAnim: _ordersAnim,
//   //           icon: Icons.shopping_cart_rounded,
//   //           color: Colors.orange,
//   //           decimals: 0,
//   //         ),
//   //         _buildStatMiniCardAnimated(
//   //           title: 'Pending',
//   //           valueAnim: _pendingAnim,
//   //           suffix: ' orders',
//   //           icon: Icons.timelapse_rounded,
//   //           color: Colors.redAccent,
//   //           decimals: 0,
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }

//   // Widget _buildStatMiniCardAnimated({
//   //   required String title,
//   //   required Animation<double> valueAnim,
//   //   String prefix = '',
//   //   String suffix = '',
//   //   required IconData icon,
//   //   required Color color,
//   //   int decimals = 0,
//   // }) => Container(
//   //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
//   //   decoration: BoxDecoration(
//   //     color: color.withOpacity(0.07),
//   //     borderRadius: BorderRadius.circular(16),
//   //     border: Border.all(color: color.withOpacity(0.18), width: 1.2),
//   //   ),
//   //   child: Row(
//   //     children: [
//   //       CircleAvatar(
//   //         backgroundColor: color.withOpacity(0.16),
//   //         child: Icon(icon, color: color, size: 20),
//   //         radius: 17,
//   //       ),
//   //       const SizedBox(width: 10),
//   //       Expanded(
//   //         child: AnimatedBuilder(
//   //           animation: valueAnim,
//   //           builder: (context, _) {
//   //             String value;
//   //             if (decimals == 0)
//   //               value = valueAnim.value.toInt().toString();
//   //             else
//   //               value = valueAnim.value.toStringAsFixed(decimals);
//   //             return Column(
//   //               crossAxisAlignment: CrossAxisAlignment.start,
//   //               children: [
//   //                 Text(
//   //                   "$prefix$value$suffix",
//   //                   style: TextStyle(
//   //                     fontSize: 15.5,
//   //                     fontWeight: FontWeight.w800,
//   //                     color: color,
//   //                   ),
//   //                 ),
//   //                 const SizedBox(height: 3),
//   //                 Text(
//   //                   title,
//   //                   style: TextStyle(
//   //                     fontSize: 11.7,
//   //                     fontWeight: FontWeight.w600,
//   //                     color: Colors.grey[700],
//   //                   ),
//   //                 ),
//   //               ],
//   //             );
//   //           },
//   //         ),
//   //       ),
//   //     ],
//   //   ),
//   // );


