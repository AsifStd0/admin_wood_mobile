import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';
import 'responsive_utils.dart';

/// Extension methods on BuildContext for responsive values
extension ResponsiveContextExtension on BuildContext {
  /// Get responsive width as percentage of screen width
  /// 
  /// Example: `Container(width: context.widthPercent(50))` // 50% of screen width
  double widthPercent(double percent) {
    return ResponsiveUtils.width(this) * (percent / 100);
  }

  /// Get responsive height as percentage of screen height
  /// 
  /// Example: `Container(height: context.heightPercent(30))` // 30% of screen height
  double heightPercent(double percent) {
    return ResponsiveUtils.height(this) * (percent / 100);
  }

  /// Get responsive font size based on screen width
  /// 
  /// Example: `Text('Hello', style: TextStyle(fontSize: context.responsiveFontSize(16)))`
  double responsiveFontSize(double baseSize) {
    return ResponsiveUtils.responsiveFontSize(this, baseSize);
  }

  /// Get responsive font size with different values for different breakpoints
  /// 
  /// Example: `context.responsiveFontSizeByBreakpoint(mobile: 14, tablet: 16, desktop: 18)`
  double responsiveFontSizeByBreakpoint({
    double? mobile,
    double? tablet,
    double? desktop,
  }) {
    final deviceType = ResponsiveUtils.getDeviceType(this);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile ?? 14.0;
      case DeviceType.tablet:
        return tablet ?? 16.0;
      case DeviceType.desktop:
        return desktop ?? 18.0;
    }
  }

  /// Get responsive padding with different values for different breakpoints
  /// 
  /// Example: `context.responsivePadding(all: 16, tablet: 24, desktop: 32)`
  EdgeInsets responsivePadding({
    double? all,
    double? mobile,
    double? tablet,
    double? desktop,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    final deviceType = ResponsiveUtils.getDeviceType(this);
    double value;
    
    if (all != null) {
      value = all;
    } else {
      switch (deviceType) {
        case DeviceType.mobile:
          value = mobile ?? 16.0;
          break;
        case DeviceType.tablet:
          value = tablet ?? 24.0;
          break;
        case DeviceType.desktop:
          value = desktop ?? 32.0;
          break;
      }
    }

    return EdgeInsets.only(
      top: top ?? vertical ?? value,
      bottom: bottom ?? vertical ?? value,
      left: left ?? horizontal ?? value,
      right: right ?? horizontal ?? value,
    );
  }

  /// Get responsive margin with different values for different breakpoints
  /// 
  /// Example: `context.responsiveMargin(all: 16, tablet: 24, desktop: 32)`
  EdgeInsets responsiveMargin({
    double? all,
    double? mobile,
    double? tablet,
    double? desktop,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    return responsivePadding(
      all: all,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      horizontal: horizontal,
      vertical: vertical,
      top: top,
      bottom: bottom,
      left: left,
      right: right,
    );
  }

  /// Get responsive value based on device type
  /// 
  /// Example: `context.responsiveValue(mobile: 1, tablet: 2, desktop: 3)`
  T responsiveValue<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final deviceType = ResponsiveUtils.getDeviceType(this);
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
  /// 
  /// Example: `context.responsiveValueBySize(xs: 1, sm: 2, md: 3, lg: 4, xl: 5, xxl: 6)`
  T responsiveValueBySize<T>({
    T? xs,
    T? sm,
    T? md,
    T? lg,
    T? xl,
    T? xxl,
  }) {
    final screenSize = ResponsiveUtils.getScreenSize(this);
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

  /// Get minimum of width and height percentages
  double minDimensionPercent(double percent) {
    final size = MediaQuery.of(this).size;
    return (size.width < size.height ? size.width : size.height) * (percent / 100);
  }

  /// Get maximum of width and height percentages
  double maxDimensionPercent(double percent) {
    final size = MediaQuery.of(this).size;
    return (size.width > size.height ? size.width : size.height) * (percent / 100);
  }
}

/// Extension methods on num for responsive calculations
extension ResponsiveNumExtension on num {
  /// Get responsive width percentage
  /// 
  /// Example: `Container(width: 50.w)` // 50% of screen width
  double w(BuildContext context) {
    return ResponsiveUtils.width(context) * (toDouble() / 100);
  }

  /// Get responsive height percentage
  /// 
  /// Example: `Container(height: 30.h)` // 30% of screen height
  double h(BuildContext context) {
    return ResponsiveUtils.height(context) * (toDouble() / 100);
  }

  /// Get responsive font size
  /// 
  /// Example: `Text('Hello', style: TextStyle(fontSize: 16.sp))`
  double sp(BuildContext context) {
    return ResponsiveUtils.responsiveFontSize(context, toDouble());
  }

  /// Get responsive radius
  /// 
  /// Example: `BorderRadius.circular(12.r)`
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
}

/// Extension methods on EdgeInsets for responsive adjustments
extension ResponsiveEdgeInsetsExtension on EdgeInsets {
  /// Scale padding/margin responsively
  /// 
  /// Example: `EdgeInsets.all(16).responsive(context, factor: 1.5)`
  EdgeInsets responsive(BuildContext context, {double factor = 1.0}) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    double scaleFactor = factor;
    
    switch (deviceType) {
      case DeviceType.mobile:
        scaleFactor = factor * 1.0;
        break;
      case DeviceType.tablet:
        scaleFactor = factor * 1.2;
        break;
      case DeviceType.desktop:
        scaleFactor = factor * 1.5;
        break;
    }

    return EdgeInsets.only(
      top: top * scaleFactor,
      bottom: bottom * scaleFactor,
      left: left * scaleFactor,
      right: right * scaleFactor,
    );
  }
}
