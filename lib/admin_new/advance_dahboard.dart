import 'package:flutter/material.dart';
import 'package:wood_service_admin/Notificaion/notificaion_screen.dart';
import 'package:wood_service_admin/admin_new/dashboard_home.dart';
import 'package:wood_service_admin/view/screens/product_management/seller_management.dart';
import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
import 'package:wood_service_admin/view/screens/payment_management/payment_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
import 'package:wood_service_admin/view/screens/user_management/user_management_screen.dart';

// class AdminDashboardScreen extends StatefulWidget {
//   const AdminDashboardScreen({super.key});

//   @override
//   _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
// }

// class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
//   int _selectedIndex = 0;

//   // Keep only essential tabs in bottom nav
//   final List<Widget> _screens = [
//     const DashboardHomeScreen(),
//     OrderManagementScreen(),
//     ProductManagementScreen(),
//   ];

//   final List<BottomNavigationBarItem> _navItems = [
//     const BottomNavigationBarItem(
//       icon: Icon(Icons.dashboard_rounded),
//       label: 'Dashboard',
//     ),
//     const BottomNavigationBarItem(
//       icon: Icon(Icons.shopping_cart_rounded),
//       label: 'Orders',
//     ),
//     const BottomNavigationBarItem(
//       icon: Icon(Icons.inventory_2_rounded),
//       label: 'Products',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_getAppBarTitle()),
//         backgroundColor: Colors.white,
//         elevation: 1,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.notifications_rounded),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => NotificationScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       drawer: _buildNavigationDrawer(),
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: _buildBeautifulNavBar(),
//     );
//   }

//   Widget _buildNavigationDrawer() {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.blue.shade700, Colors.purple.shade500],
//               ),
//             ),
//             child: const Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(
//                   radius: 30,
//                   backgroundColor: Colors.white,
//                   child: Icon(Icons.person, size: 30, color: Colors.blue),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Admin Panel',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Wood Service Marketplace',
//                   style: TextStyle(color: Colors.white70, fontSize: 12),
//                 ),
//               ],
//             ),
//           ),
//           _buildDrawerItem(Icons.dashboard_rounded, 'Dashboard', 4),
//           _buildDrawerItem(Icons.shopping_cart_rounded, 'Orders', 5),
//           _buildDrawerItem(Icons.inventory_2_rounded, 'Products', 6),
//           _buildDrawerItem(
//             Icons.store_rounded,
//             'Seller Management',
//             0,
//             isDrawer: true,
//           ),
//           _buildDrawerItem(
//             Icons.people_rounded,
//             'Buyer Management',
//             1,
//             isDrawer: true,
//           ),
//           _buildDrawerItem(
//             Icons.payment,
//             'Payment Management',
//             2,
//             isDrawer: true,
//           ),
//           _buildDrawerItem(Icons.settings, 'Settings', 3, isDrawer: true),
//         ],
//       ),
//     );
//   }

//   Widget _buildDrawerItem(
//     IconData icon,
//     String title,
//     int index, {
//     bool isDrawer = false,
//   }) {
//     return ListTile(
//       leading: Icon(
//         icon,
//         color: _selectedIndex == index ? Colors.blue : Colors.grey[700],
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//           color: _selectedIndex == index ? Colors.blue : Colors.black87,
//           fontWeight: _selectedIndex == index
//               ? FontWeight.bold
//               : FontWeight.normal,
//         ),
//       ),
//       onTap: () {
//         Navigator.pop(context); // Close drawer
//         if (isDrawer) {
//           // Navigate to drawer-specific screens
//           _navigateToDrawerScreen(index);
//         } else {
//           setState(() {
//             _selectedIndex = index - 3; // Adjust index for bottom nav items
//           });
//         }
//       },
//     );
//   }

//   void _navigateToDrawerScreen(int index) {
//     switch (index) {
//       case 0:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => SellerManagementScreen()),
//         );
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => BuyerManagementScreen()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => PaymentManagementScreen()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => AdminSettingsScreen()),
//         );
//         break;
//     }
//   }

//   String _getAppBarTitle() {
//     switch (_selectedIndex) {
//       case 0:
//         return 'Dashboard';
//       case 1:
//         return 'Order Management';
//       case 2:
//         return 'Product Management';
//       default:
//         return 'Admin Panel';
//     }
//   }

//   Widget _buildBeautifulNavBar() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: (index) => setState(() => _selectedIndex = index),
//           backgroundColor: Colors.white,
//           selectedItemColor: Colors.blue,
//           unselectedItemColor: Colors.grey[600],
//           selectedLabelStyle: const TextStyle(
//             fontWeight: FontWeight.w600,
//             fontSize: 12,
//           ),
//           unselectedLabelStyle: TextStyle(
//             fontWeight: FontWeight.w500,
//             fontSize: 12,
//             color: Colors.grey[600],
//           ),
//           type: BottomNavigationBarType.fixed,
//           elevation: 8,
//           items: _navItems,
//         ),
//       ),
//     );
//   }
// }

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardHomeScreen(),
    SellerManagementScreen(),
    BuyerManagementScreen(),

    ProductManagementScreen(),

    OrderManagementScreen(),

    AdminSettingsScreen(),
  ];

  final List<BottomNavigationBarItem> _navItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.dashboard_rounded),
      label: 'Dashboard',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.store_rounded),
      label: 'Sellers',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.people_rounded),
      label: 'Buyers',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.inventory_2_rounded),
      label: 'Products',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart_rounded),
      label: 'Orders',
    ),

    // const BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Payment'),
    const BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBeautifulNavBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBeautifulNavBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey[600],
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: Colors.grey[600],
          ),
          type: BottomNavigationBarType.fixed,
          elevation: 8,
          items: _navItems,
        ),
      ),
    );
  }
}
