import 'package:flutter/material.dart';
import 'package:wood_service_admin/admin_new/dashboard_home.dart';
import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/seller_management.dart';
import 'package:wood_service_admin/view/screens/setting/admin_setting.dart';
import 'package:wood_service_admin/view/screens/user_management/user_management_screen.dart';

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
