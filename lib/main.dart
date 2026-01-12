import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:wood_service_admin/admin_new/advance_dahboard.dart';
import 'package:wood_service_admin/view/screens/login/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Wood Service Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // home: AdminDashboardScreen(),
      home: AdminLoginScreen(),
    );
  }
}



// Manage sellers (approve/reject, view profile, warnings)

// Manage products (approve/reject, edit, block, feature)

// Manage orders (track status, update, view details)

// Manage buyers/users (ban, notifications, reset password)

// Manage payments & transactions (track, filter, reports)

// Send notifications & messages (broadcast or custom)

// View reports & analytics (sales trends, top sellers/products)

// Configure settings (categories, commissions, site info)

// Ensure security & audit (login activity, warnings, data export)