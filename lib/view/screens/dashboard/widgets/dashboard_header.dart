// import 'package:flutter/material.dart';
// import 'package:wood_service_admin/core/locator/service_locator.dart';
// import 'package:wood_service_admin/core/services/auth_service.dart';
// import 'package:wood_service_admin/view/screens/dashboard/widgets/dashboard_utils.dart';

// class DashboardHeader extends StatelessWidget {
//   const DashboardHeader({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final authService = locator<AuthService>();
//     final admin = authService.getCurrentAdmin();
//     final adminName = admin?.name ?? 'Admin';
//     // final greeting = DashboardUtils.getGreeting(adminName);

//     return Padding(
//       padding: const EdgeInsets.only(left: 16, right: 16),
//       child: Text(
//         greeting,
//         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//       ),
//     );
//   }
// }
