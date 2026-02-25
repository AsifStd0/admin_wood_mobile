import 'package:flutter/material.dart';

import 'responsive_utils.dart';
import 'screen_breakpoints.dart';

/// Default responsive configuration data
///
/// Stores default values for different breakpoints and provides
/// extension methods for responsive sizing calculations.
class ResponsiveConfig {
  ResponsiveConfig._();

  // Default font sizes for different device types
  static const double defaultMobileFontSize = 14.0;
  static const double defaultTabletFontSize = 16.0;
  static const double defaultDesktopFontSize = 18.0;

  // Default padding values
  static const double defaultMobilePadding = 16.0;
  static const double defaultTabletPadding = 24.0;
  static const double defaultDesktopPadding = 32.0;

  // Default margin values
  static const double defaultMobileMargin = 16.0;
  static const double defaultTabletMargin = 24.0;
  static const double defaultDesktopMargin = 32.0;

  // Default spacing values
  static const double defaultMobileSpacing = 8.0;
  static const double defaultTabletSpacing = 12.0;
  static const double defaultDesktopSpacing = 16.0;

  // Default icon sizes
  static const double defaultMobileIconSize = 24.0;
  static const double defaultTabletIconSize = 28.0;
  static const double defaultDesktopIconSize = 32.0;

  // Default border radius
  static const double defaultMobileBorderRadius = 8.0;
  static const double defaultTabletBorderRadius = 12.0;
  static const double defaultDesktopBorderRadius = 16.0;

  /// Get default font size for device type
  static double getDefaultFontSize(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobileFontSize;
      case DeviceType.tablet:
        return defaultTabletFontSize;
      case DeviceType.desktop:
        return defaultDesktopFontSize;
    }
  }

  /// Get default padding for device type
  static double getDefaultPadding(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobilePadding;
      case DeviceType.tablet:
        return defaultTabletPadding;
      case DeviceType.desktop:
        return defaultDesktopPadding;
    }
  }

  /// Get default margin for device type
  static double getDefaultMargin(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobileMargin;
      case DeviceType.tablet:
        return defaultTabletMargin;
      case DeviceType.desktop:
        return defaultDesktopMargin;
    }
  }

  /// Get default spacing for device type
  static double getDefaultSpacing(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobileSpacing;
      case DeviceType.tablet:
        return defaultTabletSpacing;
      case DeviceType.desktop:
        return defaultDesktopSpacing;
    }
  }

  /// Get default icon size for device type
  static double getDefaultIconSize(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobileIconSize;
      case DeviceType.tablet:
        return defaultTabletIconSize;
      case DeviceType.desktop:
        return defaultDesktopIconSize;
    }
  }

  /// Get default border radius for device type
  static double getDefaultBorderRadius(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return defaultMobileBorderRadius;
      case DeviceType.tablet:
        return defaultTabletBorderRadius;
      case DeviceType.desktop:
        return defaultDesktopBorderRadius;
    }
  }
}

/// Extension methods on num for responsive sizing
///
/// Provides convenient methods for calculating responsive dimensions
extension ResponsiveNumExtension on num {
  /// Get responsive width percentage
  ///
  /// Example: `50.w(context)` returns 50% of screen width
  double w(BuildContext context) {
    return ResponsiveUtils.width(context) * (toDouble() / 100);
  }

  /// Get responsive height percentage
  ///
  /// Example: `30.h(context)` returns 30% of screen height
  double h(BuildContext context) {
    return ResponsiveUtils.height(context) * (toDouble() / 100);
  }

  /// Get responsive font size
  ///
  /// Example: `16.sp(context)` returns responsive font size
  double sp(BuildContext context) {
    return ResponsiveUtils.responsiveFontSize(context, toDouble());
  }

  /// Get responsive radius
  ///
  /// Example: `12.r(context)` returns responsive border radius
  double r(BuildContext context) {
    final width = ResponsiveUtils.width(context);
    return (width / 100) * toDouble();
  }

  /// Get responsive value based on device type
  ///
  /// Example: `16.responsive(context, mobile: 14, tablet: 16, desktop: 18)`
  double responsive(
    BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
  }) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile ?? toDouble();
      case DeviceType.tablet:
        return tablet ?? mobile ?? toDouble();
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile ?? toDouble();
    }
  }

  /// Get responsive value based on screen size
  ///
  /// Example: `16.responsiveBySize(context, xs: 12, sm: 14, md: 16, lg: 18, xl: 20, xxl: 22)`
  double responsiveBySize(
    BuildContext context, {
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
  }) {
    final screenSize = ResponsiveUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.xs:
        return xs ?? sm ?? md ?? lg ?? xl ?? xxl ?? toDouble();
      case ScreenSize.sm:
        return sm ?? xs ?? md ?? lg ?? xl ?? xxl ?? toDouble();
      case ScreenSize.md:
        return md ?? sm ?? lg ?? xl ?? xxl ?? toDouble();
      case ScreenSize.lg:
        return lg ?? md ?? xl ?? xxl ?? toDouble();
      case ScreenSize.xl:
        return xl ?? lg ?? xxl ?? toDouble();
      case ScreenSize.xxl:
        return xxl ?? xl ?? lg ?? toDouble();
    }
  }

  /// Clamp value between min and max
  ///
  /// Example: `100.clamp(50, 200)` returns 100 clamped between 50 and 200
  double clamp(double min, double max) {
    final value = toDouble();
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  /// Scale value based on screen width
  ///
  /// Example: `100.scale(context, baseWidth: 375)` scales based on ratio
  double scale(BuildContext context, {double baseWidth = 375.0}) {
    final currentWidth = ResponsiveUtils.width(context);
    return toDouble() * (currentWidth / baseWidth);
  }
}

/// Extension methods on double for responsive calculations
extension ResponsiveDoubleExtension on double {
  /// Get responsive width percentage
  double w(BuildContext context) => (this as num).w(context);

  /// Get responsive height percentage
  double h(BuildContext context) => (this as num).h(context);

  /// Get responsive font size
  double sp(BuildContext context) => (this as num).sp(context);

  /// Get responsive radius
  double r(BuildContext context) => (this as num).r(context);
}

/// Extension methods on int for responsive calculations
extension ResponsiveIntExtension on int {
  /// Get responsive width percentage
  double w(BuildContext context) => (this as num).w(context);

  /// Get responsive height percentage
  double h(BuildContext context) => (this as num).h(context);

  /// Get responsive font size
  double sp(BuildContext context) => (this as num).sp(context);

  /// Get responsive radius
  double r(BuildContext context) => (this as num).r(context);
}

/// Helper class for responsive value calculations
class ResponsiveValue<T> {
  final T mobile;
  final T? tablet;
  final T? desktop;

  const ResponsiveValue({required this.mobile, this.tablet, this.desktop});

  /// Get value based on device type from context
  T value(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }

  /// Get value based on device type
  T getValue(DeviceType deviceType) {
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }
}

/// Helper class for responsive value by screen size
class ResponsiveValueBySize<T> {
  final T? xs;
  final T? sm;
  final T? md;
  final T? lg;
  final T? xl;
  final T? xxl;

  const ResponsiveValueBySize({
    this.xs,
    this.sm,
    this.md,
    this.lg,
    this.xl,
    this.xxl,
  });

  /// Get value based on screen size from context
  T value(BuildContext context) {
    final screenSize = ResponsiveUtils.getScreenSize(context);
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

  /// Get value based on screen size
  T getValue(ScreenSize screenSize) {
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
}
