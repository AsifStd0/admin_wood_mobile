import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:wood_service_admin/view/screens/dashboard/dashboard_screen.dart';
import 'package:wood_service_admin/view/screens/order_management/order_management_screen.dart';
import 'package:wood_service_admin/view/screens/payment_management/payment_management_screen.dart';
import 'package:wood_service_admin/view/screens/product_management/product_management_screen.dart';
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
    DashboardScreen(),
    UserManagementScreen(),
    ProductManagementScreen(),
    OrderManagementScreen(),
    PaymentManagementScreen(),
    AdminSettingsScreen(),
  ];

  final List<IconData> _navIcons = [
    Icons.dashboard,
    Icons.people,
    Icons.inventory_2,
    Icons.shopping_cart,
    Icons.payment,
    Icons.settings,
  ];

  final List<String> _navLabels = [
    'Dashboard',
    'Users',
    'Products',
    'Orders',
    'Payments',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        height: 60.0,
        items: _navIcons.map((icon) {
          return Icon(icon, size: 30, color: Colors.white);
        }).toList(),
        color: Colors.blue,
        buttonBackgroundColor: Colors.blue.shade800,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      drawer: _buildDrawer(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blue.shade800],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Admin User',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'admin@woodservice.com',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          ..._buildDrawerItems(),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDrawerItems() {
    return [
      _buildDrawerItem(Icons.dashboard, 'Dashboard', 0),
      _buildDrawerItem(Icons.people, 'User Management', 1),
      _buildDrawerItem(Icons.inventory_2, 'Product Management', 2),
      _buildDrawerItem(Icons.shopping_cart, 'Order Management', 3),
      _buildDrawerItem(Icons.payment, 'Payment Management', 4),
      _buildDrawerItem(Icons.settings, 'Settings', 5),
    ];
  }

  Widget _buildDrawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _selectedIndex == index
              ? Colors.blue.withOpacity(0.2)
              : Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: _selectedIndex == index ? Colors.blue : Colors.grey,
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: _selectedIndex == index ? Colors.blue : Colors.black87,
          fontWeight: _selectedIndex == index
              ? FontWeight.bold
              : FontWeight.normal,
        ),
      ),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}
