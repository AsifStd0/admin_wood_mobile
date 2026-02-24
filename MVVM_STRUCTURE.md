# MVVM Architecture Structure

This document explains the MVVM (Model-View-ViewModel) architecture implemented in the Wood Service Admin app.

## Architecture Overview

```
lib/
├── data/
│   ├── models/              # Data models (entities)
│   │   ├── settings_model.dart
│   │   └── ...
│   └── repositories/        # Data access layer
│       └── settings_repository.dart
│
├── view/
│   └── screens/             # UI screens (Views)
│       └── setting/
│           └── admin_setting.dart
│
└── view/screens/setting/     # ViewModels (Business logic)
    └── admin_settings_view_model.dart
```

## Components

### 1. Models (`data/models/`)
- **Purpose**: Represent data structures
- **Example**: `SettingsModel` - Contains all settings data fields
- **Responsibilities**:
  - Define data structure
  - JSON serialization/deserialization
  - Data validation

### 2. Repositories (`data/repositories/`)
- **Purpose**: Handle data operations (API calls, local storage)
- **Example**: `SettingsRepository` - Manages settings data operations
- **Responsibilities**:
  - API calls to backend
  - Data caching
  - Error handling at data layer
- **Note**: Currently using dummy data. Replace with actual API calls when backend is ready.

### 3. ViewModels (`view/screens/*/`)
- **Purpose**: Business logic and state management
- **Example**: `AdminSettingsViewModel` - Manages settings screen state
- **Responsibilities**:
  - Handle user interactions
  - Call repository methods
  - Manage loading/error states
  - Notify UI of changes (using ChangeNotifier)

### 4. Views (`view/screens/`)
- **Purpose**: UI presentation
- **Example**: `AdminSettingsScreen` - Settings UI
- **Responsibilities**:
  - Display data from ViewModel
  - Handle user input
  - Show loading/error states
  - Use AppStrings for all text

## Example: Settings Feature

### Model
```dart
class SettingsModel {
  final String platformName;
  final String platformDescription;
  // ... other fields
}
```

### Repository
```dart
class SettingsRepository {
  Future<SettingsModel> getSettings() async {
    // API call or dummy data
  }
  
  Future<bool> updateSettings(SettingsModel settings) async {
    // API call
  }
}
```

### ViewModel
```dart
class AdminSettingsViewModel extends ChangeNotifier {
  final SettingsRepository _repository = SettingsRepository();
  
  SettingsModel? _settings;
  LoadingState _loadingState = LoadingState.initial;
  
  Future<void> loadSettings() async {
    _loadingState = LoadingState.loading;
    _settings = await _repository.getSettings();
    _loadingState = LoadingState.success;
    notifyListeners();
  }
}
```

### View
```dart
class AdminSettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AdminSettingsViewModel>(
      builder: (context, viewModel, child) {
        // Use viewModel.settings, viewModel.isLoading, etc.
      },
    );
  }
}
```

## Benefits

1. **Separation of Concerns**: Clear boundaries between data, business logic, and UI
2. **Testability**: Each layer can be tested independently
3. **Maintainability**: Changes in one layer don't affect others
4. **Reusability**: ViewModels and Repositories can be reused
5. **Scalability**: Easy to add new features following the same pattern

## Best Practices

1. **Always use AppStrings** for all user-facing text
2. **Handle loading and error states** in ViewModels
3. **Use repositories** for all data operations
4. **Keep Views simple** - only UI logic, no business logic
5. **Notify listeners** when state changes in ViewModels

## Migration Guide

To migrate existing screens to MVVM:

1. **Create Model** - Extract data structure
2. **Create Repository** - Move API calls here
3. **Create ViewModel** - Move business logic from StatefulWidget
4. **Refactor View** - Use Consumer/Provider to access ViewModel
5. **Update AppStrings** - Replace hardcoded strings

## Next Steps

1. Migrate other screens to MVVM pattern
2. Add unit tests for ViewModels and Repositories
3. Implement actual API calls in repositories
4. Add error handling and retry logic
5. Implement caching strategies
