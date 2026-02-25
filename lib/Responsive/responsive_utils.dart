import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';

/// Main utility class for responsive design operations
/// 
/// Provides static methods for screen size detection, device type detection,
/// responsive value calculations, and orientation-aware utilities.
class ResponsiveUtils {
  ResponsiveUtils._();

  // Configuration
  static double _baseScreenWidth = 375.0; // iPhone X width as base
  static double _baseScreenHeight = 812.0; // iPhone X height as base
  static bool _respectTextScaleFactor = true;

  /// Set base screen dimensions for scaling calculations
  static void setBaseScreenSize({
    double? width,
    double? height,
  }) {
    if (width != null) _baseScreenWidth = width;
    if (height != null) _baseScreenHeight = height;
  }

  /// Get base screen width
  static double get baseScreenWidth => _baseScreenWidth;

  /// Get base screen height
  static double get baseScreenHeight => _baseScreenHeight;

  /// Set whether to respect text scale factor from system settings
  static void setRespectTextScaleFactor(bool respect) {
    _respectTextScaleFactor = respect;
  }

  // Screen Dimensions

  /// Get screen width
  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get screen size
  static Size size(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  /// Get device pixel ratio
  static double devicePixelRatio(BuildContext context) {
    return MediaQuery.of(context).devicePixelRatio;
  }

  /// Get text scale factor
  static double textScaleFactor(BuildContext context) {
    return MediaQuery.of(context).textScaleFactor;
  }

  /// Get status bar height
  static double statusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Get bottom padding (safe area)
  static double bottomPadding(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }

  /// Get view insets (keyboard height, etc.)
  static EdgeInsets viewInsets(BuildContext context) {
    return MediaQuery.of(context).viewInsets;
  }

  /// Get view padding (safe areas)
  static EdgeInsets viewPadding(BuildContext context) {
    return MediaQuery.of(context).viewPadding;
  }

  /// Get padding (safe areas)
  static EdgeInsets padding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Screen Size Detection

  /// Get current screen size enum
  static ScreenSize getScreenSize(BuildContext context) {
    final width = ResponsiveUtils.width(context);
    return ScreenBreakpoints.getScreenSize(width);
  }

  /// Get device type
  static DeviceType getDeviceType(BuildContext context) {
    final width = ResponsiveUtils.width(context);
    return ScreenBreakpoints.getDeviceType(width);
  }

  /// Check if screen is mobile
  static bool isMobile(BuildContext context) {
    return ScreenBreakpoints.isMobile(width(context));
  }

  /// Check if screen is tablet
  static bool isTablet(BuildContext context) {
    return ScreenBreakpoints.isTablet(width(context));
  }

  /// Check if screen is desktop
  static bool isDesktop(BuildContext context) {
    return ScreenBreakpoints.isDesktop(width(context));
  }

  /// Check if screen matches a specific size
  static bool matchesScreenSize(BuildContext context, ScreenSize size) {
    return ScreenBreakpoints.matchesScreenSize(width(context), size);
  }

  // Orientation

  /// Get current orientation
  static Orientation getOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation;
  }

  /// Check if portrait
  static bool isPortrait(BuildContext context) {
    return getOrientation(context) == Orientation.portrait;
  }

  /// Check if landscape
  static bool isLandscape(BuildContext context) {
    return getOrientation(context) == Orientation.landscape;
  }

  // Responsive Calculations

  /// Get responsive font size based on screen width
  /// 
  /// Uses a scaling factor based on screen width relative to base width
  static double responsiveFontSize(
    BuildContext context,
    double baseSize, {
    double? minSize,
    double? maxSize,
    bool useHeight = false,
  }) {
    final width = ResponsiveUtils.width(context);
    final height = ResponsiveUtils.height(context);
    final baseDimension = useHeight ? _baseScreenHeight : _baseScreenWidth;
    final currentDimension = useHeight ? height : width;
    final scaleFactor = currentDimension / baseDimension;
    var fontSize = baseSize * scaleFactor;

    // Apply text scale factor if enabled
    if (_respectTextScaleFactor) {
      fontSize *= textScaleFactor(context);
    }

    // Clamp to min/max if provided
    if (minSize != null && fontSize < minSize) fontSize = minSize;
    if (maxSize != null && fontSize > maxSize) fontSize = maxSize;

    return fontSize;
  }

  /// Get responsive value based on screen width
  /// 
  /// Returns different values for different breakpoints
  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final deviceType = getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }

  /// Get responsive value based on screen size
  static T responsiveValueBySize<T>(
    BuildContext context, {
    T? xs,
    T? sm,
    T? md,
    T? lg,
    T? xl,
    T? xxl,
  }) {
    final screenSize = getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.xs:
        return xs ?? sm ?? md ?? lg ?? xl ?? xxl!;
      case ScreenSize.sm:
        return sm ?? xs ?? md ?? lg ?? xl ?? xxl!;
      case ScreenSize.md:
        return md ?? sm ?? lg ?? xl ?? xxl!;
      case ScreenSize.lg:
        return lg ?? md ?? xl ?? xxl!;
      case ScreenSize.xl:
        return xl ?? lg ?? xxl!;
      case ScreenSize.xxl:
        return xxl ?? xl ?? lg!;
    }
  }

  /// Get width percentage
  static double widthPercent(BuildContext context, double percent) {
    return width(context) * (percent / 100);
  }

  /// Get height percentage
  static double heightPercent(BuildContext context, double percent) {
    return height(context) * (percent / 100);
  }

  /// Get minimum dimension percentage
  static double minDimensionPercent(BuildContext context, double percent) {
    final size = ResponsiveUtils.size(context);
    final minDimension = size.width < size.height ? size.width : size.height;
    return minDimension * (percent / 100);
  }

  /// Get maximum dimension percentage
  static double maxDimensionPercent(BuildContext context, double percent) {
    final size = ResponsiveUtils.size(context);
    final maxDimension = size.width > size.height ? size.width : size.height;
    return maxDimension * (percent / 100);
  }

  // Keyboard Visibility

  /// Check if keyboard is visible
  static bool isKeyboardVisible(BuildContext context) {
    return viewInsets(context).bottom > 0;
  }

  /// Get keyboard height
  static double keyboardHeight(BuildContext context) {
    return viewInsets(context).bottom;
  }

  // Platform Brightness

  /// Get platform brightness
  static Brightness platformBrightness(BuildContext context) {
    return MediaQuery.of(context).platformBrightness;
  }

  /// Check if dark mode is enabled
  static bool isDarkMode(BuildContext context) {
    return platformBrightness(context) == Brightness.dark;
  }

  /// Check if light mode is enabled
  static bool isLightMode(BuildContext context) {
    return platformBrightness(context) == Brightness.light;
  }

  // Aspect Ratio

  /// Get screen aspect ratio
  static double aspectRatio(BuildContext context) {
    final size = ResponsiveUtils.size(context);
    return size.width / size.height;
  }

  /// Check if screen is in landscape aspect ratio (> 1.0)
  static bool isWideScreen(BuildContext context) {
    return aspectRatio(context) > 1.0;
  }

  /// Check if screen is in portrait aspect ratio (< 1.0)
  static bool isTallScreen(BuildContext context) {
    return aspectRatio(context) < 1.0;
  }
}
