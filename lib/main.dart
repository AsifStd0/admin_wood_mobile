import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucment_provider.dart';
import 'package:wood_service_admin/app_theme.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/routes/app_routes.dart';
import 'package:wood_service_admin/core/services/SharedPref.dart';
import 'package:wood_service_admin/core/services/auth_service.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_provider.dart';
import 'package:wood_service_admin/view/New_ADS/new_ads_provider.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_provider.dart';
import 'package:wood_service_admin/view/screens/Reviews/reviews_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/dashboard_home.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_management_provider.dart';
import 'package:wood_service_admin/view/screens/login/login_provider.dart';
import 'package:wood_service_admin/view/screens/login/login_screen.dart';
import 'package:wood_service_admin/view/screens/setting/admin_settings_view_model.dart';
import 'package:wood_service_admin/view_model/dashboard_provider.dart';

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
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
        ChangeNotifierProvider(create: (_) => SellerManagementProvider()),
        ChangeNotifierProvider(create: (_) => BuyerManagementProvider()),
        ChangeNotifierProvider(create: (_) => ProductManagementProvider()),
        ChangeNotifierProvider(create: (_) => OrderManagementProvider()),
        ChangeNotifierProvider(create: (_) => ReviewsProvider()),
        ChangeNotifierProvider(create: (_) => AnnouncementProvider()),
        ChangeNotifierProvider(create: (_) => AdvertisementProvider()),
        ChangeNotifierProvider(create: (_) => NewAdsProvider()),
        ChangeNotifierProvider(create: (_) => AdminSettingsViewModel()),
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
            page: () => const DashboardHomeScreen(),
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
