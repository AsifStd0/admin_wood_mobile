import 'package:get_it/get_it.dart';
import 'package:wood_service_admin/core/services/SharedPref.dart';
import 'package:wood_service_admin/core/services/api_service.dart';
import 'package:wood_service_admin/core/services/auth_service.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';

/// Service Locator using GetIt for dependency injection
final GetIt locator = GetIt.instance;

/// Initialize all services
Future<void> setupServiceLocator() async {
  // Storage Service (Singleton)
  locator.registerSingleton<SharedPrefService>(SharedPrefService());
  await SharedPrefService.init();

  // API Service (Singleton)
  locator.registerSingleton<ApiService>(ApiService());

  // Auth Service (Singleton)
  locator.registerSingleton<AuthService>(AuthService());

  // Dashboard Service (Singleton)
  locator.registerSingleton<DashboardService>(DashboardService());
}

/// Helper extension for easy access to services
extension ServiceLocatorExtension on GetIt {
  SharedPrefService get sharedPrefService => get<SharedPrefService>();
  ApiService get apiService => get<ApiService>();
  AuthService get authService => get<AuthService>();
  DashboardService get dashboardService => get<DashboardService>();
}
