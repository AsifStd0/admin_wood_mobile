import 'package:flutter/material.dart';

import 'responsive_utils.dart';
import 'responsive_values.dart';
import 'screen_breakpoints.dart';

/// App-wide responsive constants for consistent spacing, font sizes, and dimensions
///
/// Usage:
/// ```dart
/// Text('Hello', style: TextStyle(fontSize: AppResponsive.fontSize(context, AppFontSize.h1)))
/// Container(padding: AppResponsive.padding(context, AppPadding.medium))
/// SizedBox(height: AppResponsive.spacing(context, AppSpacing.large))
/// ```
class AppResponsive {
  AppResponsive._();

  // ============================================
  // FONT SIZES
  // ============================================

  /// Get responsive font size
  static double fontSize(BuildContext context, AppFontSize size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (size) {
      case AppFontSize.h1:
        return deviceType == DeviceType.desktop
            ? 32.0
            : deviceType == DeviceType.tablet
            ? 28.0
            : 24.0;
      case AppFontSize.h2:
        return deviceType == DeviceType.desktop
            ? 28.0
            : deviceType == DeviceType.tablet
            ? 24.0
            : 20.0;
      case AppFontSize.h3:
        return deviceType == DeviceType.desktop
            ? 24.0
            : deviceType == DeviceType.tablet
            ? 20.0
            : 18.0;
      case AppFontSize.h4:
        return deviceType == DeviceType.desktop
            ? 20.0
            : deviceType == DeviceType.tablet
            ? 18.0
            : 16.0;
      case AppFontSize.h5:
        return deviceType == DeviceType.desktop
            ? 18.0
            : deviceType == DeviceType.tablet
            ? 16.0
            : 14.0;
      case AppFontSize.h6:
        return deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 14.0
            : 12.0;
      case AppFontSize.bodyLarge:
        return deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 15.0
            : 14.0;
      case AppFontSize.bodyMedium:
        return deviceType == DeviceType.desktop
            ? 14.0
            : deviceType == DeviceType.tablet
            ? 13.0
            : 12.0;
      case AppFontSize.bodySmall:
        return deviceType == DeviceType.desktop
            ? 12.0
            : deviceType == DeviceType.tablet
            ? 11.0
            : 10.0;
      case AppFontSize.caption:
        return deviceType == DeviceType.desktop
            ? 11.0
            : deviceType == DeviceType.tablet
            ? 10.0
            : 9.0;
      case AppFontSize.button:
        return deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 15.0
            : 14.0;
      case AppFontSize.label:
        return deviceType == DeviceType.desktop
            ? 14.0
            : deviceType == DeviceType.tablet
            ? 13.0
            : 12.0;
    }
  }

  /// Get responsive font size with custom values
  static double fontSizeCustom(
    BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveUtils.responsiveValue(
      context,
      mobile: mobile ?? 14.0,
      tablet: tablet ?? 16.0,
      desktop: desktop ?? 18.0,
    );
  }

  // ============================================
  // PADDING
  // ============================================

  /// Get responsive padding
  static EdgeInsets padding(BuildContext context, AppPadding size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    double value;
    switch (size) {
      case AppPadding.none:
        return EdgeInsets.zero;
      case AppPadding.extraSmall:
        value = deviceType == DeviceType.desktop
            ? 4.0
            : deviceType == DeviceType.tablet
            ? 4.0
            : 4.0;
        break;
      case AppPadding.small:
        value = deviceType == DeviceType.desktop
            ? 8.0
            : deviceType == DeviceType.tablet
            ? 8.0
            : 8.0;
        break;
      case AppPadding.medium:
        value = deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 16.0
            : 16.0;
        break;
      case AppPadding.large:
        value = deviceType == DeviceType.desktop
            ? 24.0
            : deviceType == DeviceType.tablet
            ? 20.0
            : 16.0;
        break;
      case AppPadding.extraLarge:
        value = deviceType == DeviceType.desktop
            ? 32.0
            : deviceType == DeviceType.tablet
            ? 28.0
            : 24.0;
        break;
      case AppPadding.huge:
        value = deviceType == DeviceType.desktop
            ? 48.0
            : deviceType == DeviceType.tablet
            ? 40.0
            : 32.0;
        break;
    }

    return EdgeInsets.all(value);
  }

  /// Get responsive padding with custom values
  static EdgeInsets paddingCustom(
    BuildContext context, {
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
    return context.responsivePadding(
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

  // ============================================
  // MARGIN
  // ============================================

  /// Get responsive margin
  static EdgeInsets margin(BuildContext context, AppMargin size) {
    return padding(context, AppPadding.values[size.index]);
  }

  /// Get responsive margin with custom values
  static EdgeInsets marginCustom(
    BuildContext context, {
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
    return context.responsiveMargin(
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

  // ============================================
  // SPACING
  // ============================================

  /// Get responsive spacing (for SizedBox height/width)
  static double spacing(BuildContext context, AppSpacing size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (size) {
      case AppSpacing.none:
        return 0.0;
      case AppSpacing.extraSmall:
        return deviceType == DeviceType.desktop
            ? 4.0
            : deviceType == DeviceType.tablet
            ? 4.0
            : 4.0;
      case AppSpacing.small:
        return deviceType == DeviceType.desktop
            ? 8.0
            : deviceType == DeviceType.tablet
            ? 8.0
            : 8.0;
      case AppSpacing.medium:
        return deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 16.0
            : 16.0;
      case AppSpacing.large:
        return deviceType == DeviceType.desktop
            ? 24.0
            : deviceType == DeviceType.tablet
            ? 20.0
            : 16.0;
      case AppSpacing.extraLarge:
        return deviceType == DeviceType.desktop
            ? 32.0
            : deviceType == DeviceType.tablet
            ? 28.0
            : 24.0;
      case AppSpacing.huge:
        return deviceType == DeviceType.desktop
            ? 48.0
            : deviceType == DeviceType.tablet
            ? 40.0
            : 32.0;
    }
  }

  // ============================================
  // BORDER RADIUS
  // ============================================

  /// Get responsive border radius
  static double radius(BuildContext context, AppRadius size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (size) {
      case AppRadius.none:
        return 0.0;
      case AppRadius.small:
        return deviceType == DeviceType.desktop
            ? 8.0
            : deviceType == DeviceType.tablet
            ? 8.0
            : 6.0;
      case AppRadius.medium:
        return deviceType == DeviceType.desktop
            ? 12.0
            : deviceType == DeviceType.tablet
            ? 12.0
            : 10.0;
      case AppRadius.large:
        return deviceType == DeviceType.desktop
            ? 16.0
            : deviceType == DeviceType.tablet
            ? 16.0
            : 14.0;
      case AppRadius.extraLarge:
        return deviceType == DeviceType.desktop
            ? 24.0
            : deviceType == DeviceType.tablet
            ? 20.0
            : 16.0;
      case AppRadius.circular:
        return deviceType == DeviceType.desktop
            ? 999.0
            : deviceType == DeviceType.tablet
            ? 999.0
            : 999.0;
    }
  }

  // ============================================
  // ICON SIZES
  // ============================================

  /// Get responsive icon size
  static double iconSize(BuildContext context, AppIconSize size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (size) {
      case AppIconSize.small:
        return deviceType == DeviceType.desktop
            ? 20.0
            : deviceType == DeviceType.tablet
            ? 20.0
            : 18.0;
      case AppIconSize.medium:
        return deviceType == DeviceType.desktop
            ? 24.0
            : deviceType == DeviceType.tablet
            ? 24.0
            : 22.0;
      case AppIconSize.large:
        return deviceType == DeviceType.desktop
            ? 32.0
            : deviceType == DeviceType.tablet
            ? 30.0
            : 28.0;
      case AppIconSize.extraLarge:
        return deviceType == DeviceType.desktop
            ? 48.0
            : deviceType == DeviceType.tablet
            ? 44.0
            : 40.0;
    }
  }

  // ============================================
  // BUTTON HEIGHTS
  // ============================================

  /// Get responsive button height
  static double buttonHeight(BuildContext context, AppButtonHeight size) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (size) {
      case AppButtonHeight.small:
        return deviceType == DeviceType.desktop
            ? 36.0
            : deviceType == DeviceType.tablet
            ? 36.0
            : 32.0;
      case AppButtonHeight.medium:
        return deviceType == DeviceType.desktop
            ? 48.0
            : deviceType == DeviceType.tablet
            ? 44.0
            : 40.0;
      case AppButtonHeight.large:
        return deviceType == DeviceType.desktop
            ? 56.0
            : deviceType == DeviceType.tablet
            ? 52.0
            : 48.0;
    }
  }

  // ============================================
  // CONTAINER WIDTHS
  // ============================================

  /// Get responsive container max width
  static double containerMaxWidth(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    switch (deviceType) {
      case DeviceType.mobile:
        return double.infinity;
      case DeviceType.tablet:
        return 768.0;
      case DeviceType.desktop:
        return 1200.0;
    }
  }

  /// Get responsive card width
  static double cardWidth(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    final screenWidth = ResponsiveUtils.width(context);

    switch (deviceType) {
      case DeviceType.mobile:
        return screenWidth * 0.95;
      case DeviceType.tablet:
        return screenWidth * 0.85;
      case DeviceType.desktop:
        return 600.0;
    }
  }
}

// ============================================
// ENUMS
// ============================================

enum AppFontSize {
  h1,
  h2,
  h3,
  h4,
  h5,
  h6,
  bodyLarge,
  bodyMedium,
  bodySmall,
  caption,
  button,
  label,
}

enum AppPadding { none, extraSmall, small, medium, large, extraLarge, huge }

enum AppMargin { none, extraSmall, small, medium, large, extraLarge, huge }

enum AppSpacing { none, extraSmall, small, medium, large, extraLarge, huge }

enum AppRadius { none, small, medium, large, extraLarge, circular }

enum AppIconSize { small, medium, large, extraLarge }

enum AppButtonHeight { small, medium, large }
