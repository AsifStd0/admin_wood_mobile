import 'package:get_it/get_it.dart';
import 'package:wood_service_admin/core/services/api_service.dart';
import 'package:wood_service_admin/core/services/storage_service.dart';

/// Service Locator using GetIt for dependency injection
final GetIt locator = GetIt.instance;

/// Initialize all services
Future<void> setupServiceLocator() async {
  // Storage Service (Singleton)
  locator.registerSingleton<StorageService>(StorageService.instance);
  await locator<StorageService>().init();

  // API Service (Singleton)
  locator.registerSingleton<ApiService>(ApiService());
}

/// Helper extension for easy access to services
extension ServiceLocatorExtension on GetIt {
  StorageService get storageService => get<StorageService>();
  ApiService get apiService => get<ApiService>();
}
