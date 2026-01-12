// import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:wood_service_admin/view/screens/dashboard/dashboard_screen.dart';
// import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
// import 'package:wood_service_admin/view/screens/payment_management/payment_management_screen.dart';
// import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
// import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
// import 'package:wood_service_admin/view/screens/user_management/user_management_screen.dart';

// class AdminDashboardScreen extends StatefulWidget {
//   const AdminDashboardScreen({super.key});

//   @override
//   _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
// }

// class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     DashboardScreen(),

//     // ProductManagementScreen(),
//     // OrderManagementScreen(),
//     // PaymentManagementScreen(),
//     AdminSettingsScreen(),
//   ];

//   final List<IconData> _navIcons = [
//     Icons.dashboard,
//     // Icons.inventory_2,
//     // Icons.shopping_cart,
//     // Icons.payment,
//     Icons.settings,
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: CurvedNavigationBar(
//         index: _selectedIndex,
//         height: 60.0,
//         items: _navIcons.map((icon) {
//           return Icon(icon, size: 30, color: Colors.white);
//         }).toList(),
//         color: Colors.blue,
//         buttonBackgroundColor: Colors.blue.shade800,
//         backgroundColor: Colors.transparent,
//         animationCurve: Curves.easeInOut,
//         animationDuration: Duration(milliseconds: 300),
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }
