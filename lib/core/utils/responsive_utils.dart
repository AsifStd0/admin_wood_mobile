import 'package:get/get.dart';

/// Responsive utilities using GetX
/// GetX provides: Get.width, Get.height for screen dimensions
/// For responsive sizing, use percentage-based calculations
class ResponsiveUtils {
  ResponsiveUtils._();

  /// Get screen width
  static double get screenWidth => Get.width;

  /// Get screen height
  static double get screenHeight => Get.height;

  /// Get status bar height
  static double get statusBarHeight => Get.statusBarHeight;

  /// Get bottom bar height
  static double get bottomBarHeight => Get.bottomBarHeight;

  /// Check if screen is phone (width < 600)
  static bool get isPhone => Get.width < 600;

  /// Check if screen is tablet (600 <= width < 1024)
  static bool get isTablet => Get.width >= 600 && Get.width < 1024;

  /// Check if screen is desktop (width >= 1024)
  static bool get isDesktop => Get.width >= 1024;
}

/// Extension on num for responsive width (percentage of screen width)
/// Example: Container(width: 50.w) // 50% of screen width
extension ResponsiveWidth on num {
  double get w => Get.width * (toDouble() / 100);
}

/// Extension on num for responsive height (percentage of screen height)
/// Example: Container(height: 30.h) // 30% of screen height
extension ResponsiveHeight on num {
  double get h => Get.height * (toDouble() / 100);
}

/// Extension on num for responsive font size
/// Example: Text('Hello', style: TextStyle(fontSize: 16.sp))
extension ResponsiveFontSize on num {
  double get sp => (Get.width / 3.75) * (toDouble() / 100);
}

/// Extension on num for responsive radius
/// Example: BorderRadius.circular(12.r)
extension ResponsiveRadius on num {
  double get r => (Get.width / 100) * toDouble();
}
