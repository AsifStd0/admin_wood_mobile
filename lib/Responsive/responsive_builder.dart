import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';
import 'responsive_utils.dart';

/// A builder widget that provides responsive information
/// 
/// Similar to LayoutBuilder but with breakpoint-aware callbacks
/// 
/// Example:
/// ```dart
/// ResponsiveBuilder(
///   builder: (context, screenSize, deviceType) {
///     return Text('Screen: $screenSize, Device: $deviceType');
///   },
/// )
/// ```
class ResponsiveBuilder extends StatelessWidget {
  /// Builder function that receives context, screenSize, and deviceType
  final Widget Function(
    BuildContext context,
    ScreenSize screenSize,
    DeviceType deviceType,
  ) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = ResponsiveUtils.getScreenSize(context);
    final deviceType = ResponsiveUtils.getDeviceType(context);
    
    return builder(context, screenSize, deviceType);
  }
}

/// A builder widget that provides orientation information
/// 
/// Example:
/// ```dart
/// OrientationResponsiveBuilder(
///   builder: (context, orientation) {
///     return orientation == Orientation.portrait
///       ? PortraitLayout()
///       : LandscapeLayout();
///   },
/// )
/// ```
class OrientationResponsiveBuilder extends StatelessWidget {
  /// Builder function that receives context and orientation
  final Widget Function(BuildContext context, Orientation orientation) builder;

  const OrientationResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final orientation = ResponsiveUtils.getOrientation(context);
    return builder(context, orientation);
  }
}

/// A builder widget that provides device type information
/// 
/// Example:
/// ```dart
/// DeviceTypeBuilder(
///   builder: (context, deviceType) {
///     switch (deviceType) {
///       case DeviceType.mobile:
///         return MobileLayout();
///       case DeviceType.tablet:
///         return TabletLayout();
///       case DeviceType.desktop:
///         return DesktopLayout();
///     }
///   },
/// )
/// ```
class DeviceTypeBuilder extends StatelessWidget {
  /// Builder function that receives context and deviceType
  final Widget Function(BuildContext context, DeviceType deviceType) builder;

  const DeviceTypeBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    return builder(context, deviceType);
  }
}

/// A builder widget that provides screen size information
/// 
/// Example:
/// ```dart
/// ScreenSizeBuilder(
///   builder: (context, screenSize) {
///     return Text('Current screen size: $screenSize');
///   },
/// )
/// ```
class ScreenSizeBuilder extends StatelessWidget {
  /// Builder function that receives context and screenSize
  final Widget Function(BuildContext context, ScreenSize screenSize) builder;

  const ScreenSizeBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = ResponsiveUtils.getScreenSize(context);
    return builder(context, screenSize);
  }
}

/// A builder widget that provides comprehensive responsive information
/// 
/// Example:
/// ```dart
/// ResponsiveInfoBuilder(
///   builder: (context, info) {
///     return Column(
///       children: [
///         Text('Width: ${info.width}'),
///         Text('Height: ${info.height}'),
///         Text('Device: ${info.deviceType}'),
///         Text('Orientation: ${info.orientation}'),
///       ],
///     );
///   },
/// )
/// ```
class ResponsiveInfoBuilder extends StatelessWidget {
  /// Builder function that receives context and ResponsiveInfo
  final Widget Function(BuildContext context, ResponsiveInfo info) builder;

  const ResponsiveInfoBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final info = ResponsiveInfo.fromContext(context);
    return builder(context, info);
  }
}

/// Comprehensive responsive information class
class ResponsiveInfo {
  /// Screen width
  final double width;

  /// Screen height
  final double height;

  /// Device type
  final DeviceType deviceType;

  /// Screen size
  final ScreenSize screenSize;

  /// Orientation
  final Orientation orientation;

  /// Device pixel ratio
  final double devicePixelRatio;

  /// Text scale factor
  final double textScaleFactor;

  /// Aspect ratio
  final double aspectRatio;

  /// Status bar height
  final double statusBarHeight;

  /// Bottom padding (safe area)
  final double bottomPadding;

  /// Is keyboard visible
  final bool isKeyboardVisible;

  /// Platform brightness
  final Brightness platformBrightness;

  ResponsiveInfo({
    required this.width,
    required this.height,
    required this.deviceType,
    required this.screenSize,
    required this.orientation,
    required this.devicePixelRatio,
    required this.textScaleFactor,
    required this.aspectRatio,
    required this.statusBarHeight,
    required this.bottomPadding,
    required this.isKeyboardVisible,
    required this.platformBrightness,
  });

  /// Create ResponsiveInfo from BuildContext
  factory ResponsiveInfo.fromContext(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    return ResponsiveInfo(
      width: width,
      height: height,
      deviceType: ResponsiveUtils.getDeviceType(context),
      screenSize: ResponsiveUtils.getScreenSize(context),
      orientation: ResponsiveUtils.getOrientation(context),
      devicePixelRatio: mediaQuery.devicePixelRatio,
      textScaleFactor: mediaQuery.textScaleFactor,
      aspectRatio: width / height,
      statusBarHeight: mediaQuery.padding.top,
      bottomPadding: mediaQuery.padding.bottom,
      isKeyboardVisible: ResponsiveUtils.isKeyboardVisible(context),
      platformBrightness: mediaQuery.platformBrightness,
    );
  }

  /// Check if mobile
  bool get isMobile => deviceType == DeviceType.mobile;

  /// Check if tablet
  bool get isTablet => deviceType == DeviceType.tablet;

  /// Check if desktop
  bool get isDesktop => deviceType == DeviceType.desktop;

  /// Check if portrait
  bool get isPortrait => orientation == Orientation.portrait;

  /// Check if landscape
  bool get isLandscape => orientation == Orientation.landscape;

  /// Check if dark mode
  bool get isDarkMode => platformBrightness == Brightness.dark;

  /// Check if light mode
  bool get isLightMode => platformBrightness == Brightness.light;
}
