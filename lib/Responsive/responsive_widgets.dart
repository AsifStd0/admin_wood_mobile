import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';
import 'responsive_utils.dart';

/// A container that adapts its properties based on screen size
/// 
/// Example:
/// ```dart
/// ResponsiveContainer(
///   mobile: Container(width: 100),
///   tablet: Container(width: 200),
///   desktop: Container(width: 300),
/// )
/// ```
class ResponsiveContainer extends StatelessWidget {
  /// Widget to show on mobile
  final Widget mobile;

  /// Widget to show on tablet
  final Widget? tablet;

  /// Widget to show on desktop
  final Widget? desktop;

  const ResponsiveContainer({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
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
}

/// A row that adapts its layout based on screen size
/// 
/// Automatically adjusts spacing and alignment for different screen sizes
class ResponsiveRow extends StatelessWidget {
  /// Children widgets
  final List<Widget> children;

  /// Main axis alignment
  final MainAxisAlignment mainAxisAlignment;

  /// Cross axis alignment
  final CrossAxisAlignment crossAxisAlignment;

  /// Main axis size
  final MainAxisSize mainAxisSize;

  /// Spacing between children
  final double? spacing;

  /// Responsive spacing (mobile, tablet, desktop)
  final ResponsiveSpacing? responsiveSpacing;

  const ResponsiveRow({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.spacing,
    this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    double? finalSpacing;
    
    if (responsiveSpacing != null) {
      final deviceType = ResponsiveUtils.getDeviceType(context);
      switch (deviceType) {
        case DeviceType.mobile:
          finalSpacing = responsiveSpacing!.mobile;
          break;
        case DeviceType.tablet:
          finalSpacing = responsiveSpacing!.tablet;
          break;
        case DeviceType.desktop:
          finalSpacing = responsiveSpacing!.desktop;
          break;
      }
    } else {
      finalSpacing = spacing;
    }

    if (finalSpacing != null && finalSpacing > 0) {
      return Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: _buildChildrenWithSpacing(finalSpacing),
      );
    }

    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: children,
    );
  }

  List<Widget> _buildChildrenWithSpacing(double spacing) {
    if (children.isEmpty) return [];
    
    final List<Widget> spacedChildren = [children.first];
    for (int i = 1; i < children.length; i++) {
      spacedChildren.add(SizedBox(width: spacing));
      spacedChildren.add(children[i]);
    }
    return spacedChildren;
  }
}

/// A column that adapts its layout based on screen size
/// 
/// Automatically adjusts spacing and alignment for different screen sizes
class ResponsiveColumn extends StatelessWidget {
  /// Children widgets
  final List<Widget> children;

  /// Main axis alignment
  final MainAxisAlignment mainAxisAlignment;

  /// Cross axis alignment
  final CrossAxisAlignment crossAxisAlignment;

  /// Main axis size
  final MainAxisSize mainAxisSize;

  /// Spacing between children
  final double? spacing;

  /// Responsive spacing (mobile, tablet, desktop)
  final ResponsiveSpacing? responsiveSpacing;

  const ResponsiveColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.spacing,
    this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    double? finalSpacing;
    
    if (responsiveSpacing != null) {
      final deviceType = ResponsiveUtils.getDeviceType(context);
      switch (deviceType) {
        case DeviceType.mobile:
          finalSpacing = responsiveSpacing!.mobile;
          break;
        case DeviceType.tablet:
          finalSpacing = responsiveSpacing!.tablet;
          break;
        case DeviceType.desktop:
          finalSpacing = responsiveSpacing!.desktop;
          break;
      }
    } else {
      finalSpacing = spacing;
    }

    if (finalSpacing != null && finalSpacing > 0) {
      return Column(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: _buildChildrenWithSpacing(finalSpacing),
      );
    }

    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: children,
    );
  }

  List<Widget> _buildChildrenWithSpacing(double spacing) {
    if (children.isEmpty) return [];
    
    final List<Widget> spacedChildren = [children.first];
    for (int i = 1; i < children.length; i++) {
      spacedChildren.add(SizedBox(height: spacing));
      spacedChildren.add(children[i]);
    }
    return spacedChildren;
  }
}

/// Responsive spacing configuration
class ResponsiveSpacing {
  final double mobile;
  final double? tablet;
  final double? desktop;

  const ResponsiveSpacing({
    required this.mobile,
    this.tablet,
    this.desktop,
  });
}

/// A GridView that adapts its crossAxisCount based on screen size
/// 
/// Example:
/// ```dart
/// ResponsiveGridView(
///   mobile: 2,
///   tablet: 3,
///   desktop: 4,
///   children: items,
/// )
/// ```
class ResponsiveGridView extends StatelessWidget {
  /// Number of columns on mobile
  final int mobile;

  /// Number of columns on tablet
  final int? tablet;

  /// Number of columns on desktop
  final int? desktop;

  /// Children widgets
  final List<Widget> children;

  /// Cross axis spacing
  final double crossAxisSpacing;

  /// Main axis spacing
  final double mainAxisSpacing;

  /// Child aspect ratio
  final double? childAspectRatio;

  /// Scroll direction
  final Axis scrollDirection;

  /// Scroll physics
  final ScrollPhysics? physics;

  /// Shrink wrap
  final bool shrinkWrap;

  const ResponsiveGridView({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    required this.children,
    this.crossAxisSpacing = 8.0,
    this.mainAxisSpacing = 8.0,
    this.childAspectRatio,
    this.scrollDirection = Axis.vertical,
    this.physics,
    this.shrinkWrap = false,
  });

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    final crossAxisCount = _getCrossAxisCount(deviceType);

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing,
        mainAxisSpacing: mainAxisSpacing,
        childAspectRatio: childAspectRatio ?? 1.0,
      ),
      scrollDirection: scrollDirection,
      physics: physics,
      shrinkWrap: shrinkWrap,
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }

  int _getCrossAxisCount(DeviceType deviceType) {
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

/// An adaptive layout widget that changes structure based on screen size
/// 
/// Example:
/// ```dart
/// AdaptiveLayout(
///   mobile: Column(children: [...]),
///   tablet: Row(children: [...]),
///   desktop: GridView(...),
/// )
/// ```
class AdaptiveLayout extends StatelessWidget {
  /// Layout for mobile
  final Widget mobile;

  /// Layout for tablet
  final Widget? tablet;

  /// Layout for desktop
  final Widget? desktop;

  const AdaptiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveContainer(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}

/// A widget that conditionally shows/hides based on breakpoints
/// 
/// Example:
/// ```dart
/// ConditionalVisibility(
///   showOn: [DeviceType.mobile, DeviceType.tablet],
///   child: Text('Hidden on desktop'),
/// )
/// ```
class ConditionalVisibility extends StatelessWidget {
  /// Child widget
  final Widget child;

  /// Device types to show on
  final List<DeviceType>? showOn;

  /// Device types to hide on
  final List<DeviceType>? hideOn;

  /// Screen sizes to show on
  final List<ScreenSize>? showOnSize;

  /// Screen sizes to hide on
  final List<ScreenSize>? hideOnSize;

  const ConditionalVisibility({
    super.key,
    required this.child,
    this.showOn,
    this.hideOn,
    this.showOnSize,
    this.hideOnSize,
  });

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    final screenSize = ResponsiveUtils.getScreenSize(context);

    // Check device type conditions
    if (showOn != null && !showOn!.contains(deviceType)) {
      return const SizedBox.shrink();
    }

    if (hideOn != null && hideOn!.contains(deviceType)) {
      return const SizedBox.shrink();
    }

    // Check screen size conditions
    if (showOnSize != null && !showOnSize!.contains(screenSize)) {
      return const SizedBox.shrink();
    }

    if (hideOnSize != null && hideOnSize!.contains(screenSize)) {
      return const SizedBox.shrink();
    }

    return child;
  }
}
