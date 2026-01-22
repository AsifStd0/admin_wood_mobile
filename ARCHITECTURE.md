# Wood Service Admin - MVVM Architecture

## Project Structure

This project follows a clean MVVM (Model-View-ViewModel) architecture pattern with GetX for state management and GetIt for dependency injection.

## Folder Structure

```
lib/
├── core/
│   ├── base/
│   │   └── base_controller.dart          # Base GetX controller
│   ├── constants/
│   │   ├── app_strings.dart              # Centralized app strings
│   │   └── app_endpoints.dart            # API endpoints
│   ├── locator/
│   │   └── service_locator.dart          # Service locator (GetIt)
│   ├── routes/
│   │   └── app_routes.dart               # App route definitions
│   ├── services/
│   │   ├── api_service.dart              # API service (Dio)
│   │   └── storage_service.dart          # Local storage (SharedPreferences)
│   ├── theme/
│   │   └── app_color.dart                # App color definitions
│   └── utils/
│       ├── debouncer.dart
│       └── responsive_utils.dart         # Responsive utilities (.w, .h, .sp, .r)
│
├── data/
│   ├── models/                           # Data models
│   └── repositories/                     # Data repositories (to be created)
│
├── view/
│   ├── screens/                          # UI screens
│   └── widgets/                          # Reusable widgets
│
└── view_model/                           # GetX controllers (to be created)
```

## Key Features

### 1. Centralized Strings (`lib/core/constants/app_strings.dart`)
All text strings are centralized for easy customization and localization.

**Usage:**
```dart
import 'package:wood_service_admin/core/constants/app_strings.dart';

Text(AppStrings.login)
Text(AppStrings.emailAddress)
```

### 2. Service Locator (`lib/core/locator/service_locator.dart`)
Dependency injection using GetIt for clean architecture.

**Usage:**
```dart
import 'package:wood_service_admin/core/locator/service_locator.dart';

final apiService = locator<ApiService>();
final storageService = locator<StorageService>();
```

### 3. API Service (`lib/core/services/api_service.dart`)
Centralized API service using Dio with automatic token injection.

**Setup:**
- Update `AppEndpoints.baseUrl` with your actual API base URL
- Token is automatically added to requests from storage

**Usage:**
```dart
final apiService = locator<ApiService>();
final response = await apiService.get(AppEndpoints.products);
```

### 4. Storage Service (`lib/core/services/storage_service.dart`)
Local storage management using SharedPreferences.

**Usage:**
```dart
final storageService = locator<StorageService>();
await storageService.saveAuthToken('token');
final token = storageService.getAuthToken();
```

### 5. Base Controller (`lib/core/base/base_controller.dart`)
Base GetX controller with common functionality (loading, error, success states).

**Usage:**
```dart
class LoginController extends BaseController {
  Future<void> login() async {
    setLoading(true);
    try {
      // API call
      setSuccessMessage(AppStrings.loginSuccess);
    } catch (e) {
      handleError(e);
    } finally {
      setLoading(false);
    }
  }
}
```

### 6. Responsive Design (`lib/core/utils/responsive_utils.dart`)
Responsive utilities using GetX extensions.

**Usage:**
```dart
import 'package:wood_service_admin/core/utils/responsive_utils.dart';

Container(
  width: 50.w,        // 50% of screen width
  height: 30.h,       // 30% of screen height
  child: Text(
    'Hello',
    style: TextStyle(fontSize: 16.sp),  // Responsive font size
  ),
)

BorderRadius.circular(12.r)  // Responsive radius
```

**Available Extensions:**
- `.w` - Responsive width (percentage of screen width)
- `.h` - Responsive height (percentage of screen height)
- `.sp` - Responsive font size
- `.r` - Responsive radius

## Dependencies

- **get**: ^4.7.2 - State management and routing
- **get_it**: ^7.7.0 - Dependency injection
- **dio**: ^5.4.0 - HTTP client
- **shared_preferences**: ^2.2.2 - Local storage

## Next Steps

1. **Create ViewModels/Controllers** for each screen
   - Place in `lib/view_model/` or `lib/controllers/`
   - Extend `BaseController`
   - Use service locator for dependencies

2. **Create Repositories** for data layer
   - Place in `lib/data/repositories/`
   - Use API service for network calls
   - Register in service locator

3. **Update Screens** to use GetX controllers
   - Replace StatefulWidget with GetView/GetWidget
   - Use responsive extensions (.w, .h, .sp, .r)
   - Use AppStrings for all text

4. **Set Up API Base URL**
   - Update `AppEndpoints.baseUrl` in `lib/core/constants/app_endpoints.dart`

5. **Implement Routing**
   - Add all routes in `main.dart`
   - Use GetX navigation

## Example: Refactoring a Screen to MVVM

### Before (StatefulWidget):
```dart
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    // API call
    setState(() => _isLoading = false);
  }
}
```

### After (GetX):
```dart
// Controller
class LoginController extends BaseController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  final apiService = locator<ApiService>();

  Future<void> login() async {
    setLoading(true);
    try {
      final response = await apiService.post(
        AppEndpoints.login,
        data: {
          'email': emailController.text,
          'password': passwordController.text,
        },
      );
      // Handle success
      Get.toNamed(AppRoutes.dashboard);
    } catch (e) {
      handleError(e);
    } finally {
      setLoading(false);
    }
  }
}

// View
class LoginScreen extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => controller.isLoading 
        ? CircularProgressIndicator()
        : Column(
            children: [
              TextField(controller: controller.emailController),
              ElevatedButton(
                onPressed: controller.login,
                child: Text(AppStrings.login),
              ),
            ],
          ),
      ),
    );
  }
}
```

## Benefits of This Architecture

1. **Separation of Concerns**: Clear separation between View, ViewModel, and Model
2. **Testability**: Easy to test controllers and services independently
3. **Maintainability**: Centralized strings, services, and configurations
4. **Scalability**: Easy to add new features following the same pattern
5. **Responsive**: Built-in responsive utilities
6. **Type Safety**: Strong typing with GetIt service locator
