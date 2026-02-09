import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/admin_new/dashboard_home.dart';
import 'package:wood_service_admin/app_theme.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/routes/app_routes.dart';
import 'package:wood_service_admin/core/services/SharedPref.dart';
import 'package:wood_service_admin/core/services/auth_service.dart';
import 'package:wood_service_admin/view/screens/login/login_provider.dart';
import 'package:wood_service_admin/view/screens/login/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  await SharedPrefService.init();

  // Initialize service locator
  await setupServiceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if user is already logged in
    final authService = locator<AuthService>();
    final initialRoute = authService.isLoggedIn()
        ? AppRoutes.dashboard
        : AppRoutes.login;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        // Add more providers here
      ],
      child: GetMaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: themeData,
        initialRoute: initialRoute,
        getPages: [
          GetPage(name: AppRoutes.login, page: () => const AdminLoginScreen()),
          GetPage(
            name: AppRoutes.dashboard,
            page: () => DashboardHomeScreen(
              stats: {
                'totalRevenue': 1283.95,
                'totalOrders': 41.23,
                'pendingOrders': 9.4,
              },
              username: 'Admin',
            ),
          ),
          // Add more routes as needed
        ],
        // Fallback to login if route not found
        unknownRoute: GetPage(
          name: '/notfound',
          page: () =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        ),
      ),
    );
  }
}
