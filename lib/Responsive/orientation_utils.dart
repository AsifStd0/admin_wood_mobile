import 'package:flutter/material.dart';

import 'screen_breakpoints.dart';

/// Utilities for handling device orientation
class OrientationUtils {
  OrientationUtils._();

  /// Get current orientation from MediaQuery
  static Orientation getOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation;
  }

  /// Check if device is in portrait mode
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Check if device is in landscape mode
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Get screen width considering orientation
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height considering orientation
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get the shorter dimension (always width in portrait, height in landscape)
  static double getShorterDimension(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width < size.height ? size.width : size.height;
  }

  /// Get the longer dimension (always height in portrait, width in landscape)
  static double getLongerDimension(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width > size.height ? size.width : size.height;
  }

  /// Get aspect ratio of the screen
  static double getAspectRatio(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width / size.height;
  }

  /// Check if device is in portrait and mobile
  static bool isPortraitMobile(BuildContext context) {
    final width = getWidth(context);
    return isPortrait(context) && ScreenBreakpoints.isMobile(width);
  }

  /// Check if device is in landscape and mobile
  static bool isLandscapeMobile(BuildContext context) {
    final width = getWidth(context);
    return isLandscape(context) && ScreenBreakpoints.isMobile(width);
  }
}

/// Widget that builds different widgets based on orientation
class OrientationBuilder extends StatelessWidget {
  /// Widget to show in portrait mode
  final Widget portrait;

  /// Widget to show in landscape mode
  final Widget? landscape;

  /// Optional callback for orientation changes
  final ValueChanged<Orientation>? onOrientationChange;

  const OrientationBuilder({
    super.key,
    required this.portrait,
    this.landscape,
    this.onOrientationChange,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;

        // Call callback if provided
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onOrientationChange?.call(orientation);
        });

        if (orientation == Orientation.landscape && landscape != null) {
          return landscape!;
        }
        return portrait;
      },
    );
  }
}

/// Widget that builds different widgets based on orientation with builder pattern
class OrientationResponsiveBuilder extends StatelessWidget {
  /// Builder function that receives context and orientation
  final Widget Function(BuildContext context, Orientation orientation) builder;

  const OrientationResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;
        return builder(context, orientation);
      },
    );
  }
}

/// Extension methods on BuildContext for orientation utilities
extension OrientationExtension on BuildContext {
  /// Get current orientation
  Orientation get orientation => OrientationUtils.getOrientation(this);

  /// Check if in portrait mode
  bool get isPortrait => OrientationUtils.isPortrait(this);

  /// Check if in landscape mode
  bool get isLandscape => OrientationUtils.isLandscape(this);

  /// Get shorter dimension
  double get shorterDimension => OrientationUtils.getShorterDimension(this);

  /// Get longer dimension
  double get longerDimension => OrientationUtils.getLongerDimension(this);

  /// Get aspect ratio
  double get aspectRatio => OrientationUtils.getAspectRatio(this);
}
