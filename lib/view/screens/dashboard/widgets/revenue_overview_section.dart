// import 'package:flutter/material.dart';
// import 'package:wood_service_admin/core/utils/responsive_utils.dart';
// import 'package:wood_service_admin/data/models/dashboard_model.dart';
// import 'package:wood_service_admin/data/models/dashboard_model_home.dart';
// import 'package:wood_service_admin/view/screens/dashboard/widgets/stat_card.dart';

// /// Revenue Overview Section Widget
// class RevenueOverviewSection extends StatelessWidget {
//   final DashboardStatsModel? stats;

//   const RevenueOverviewSection({super.key, this.stats});

//   @override
//   Widget build(BuildContext context) {
//     if (stats == null) {
//       return const SizedBox.shrink();
//     }

//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 18.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16.r),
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
//           Text(
//             'Today Overview',
//             style: TextStyle(
//               fontSize: 15.sp,
//               fontWeight: FontWeight.w600,
//               color: Colors.grey.shade800,
//             ),
//           ),
//           SizedBox(height: 4.h),
//           Text(
//             'Platform performance summary',
//             style: TextStyle(fontSize: 11.sp, color: Colors.grey.shade500),
//           ),
//           SizedBox(height: 14.h),
//           Row(
//             children: [
//               StatMiniCard(
//                 icon: Icons.attach_money,
//                 title: 'Revenue',
//                 value:
//                     '${stats!.revenue.currency} ${stats!.revenue.total.toStringAsFixed(2)}',
//                 color: Colors.green,
//               ),
//               SizedBox(width: 8.w),
//               StatMiniCard(
//                 icon: Icons.shopping_cart,
//                 title: 'Active Orders',
//                 value: stats!.orders.active.toString(),
//                 color: Colors.orange,
//               ),
//               SizedBox(width: 8.w),
//               StatMiniCard(
//                 icon: Icons.pending_actions,
//                 title: 'Pending',
//                 value: stats!.orders.pending.toString(),
//                 color: Colors.red,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
