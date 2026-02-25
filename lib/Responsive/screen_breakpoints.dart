/// Enum representing different device types
enum DeviceType {
  /// Mobile phones (width < 600)
  mobile,

  /// Tablets (600 <= width < 1024)
  tablet,

  /// Desktop computers (width >= 1024)
  desktop,
}

/// Enum representing screen size breakpoints
enum ScreenSize {
  /// Extra small screens (< 360px)
  xs,

  /// Small screens (360px - 599px)
  sm,

  /// Medium screens (600px - 959px)
  md,

  /// Large screens (960px - 1279px)
  lg,

  /// Extra large screens (1280px - 1919px)
  xl,

  /// 2X Extra large screens (>= 1920px)
  xxl,
}

/// Screen breakpoint constants for responsive design
///
/// These breakpoints follow Material Design guidelines and common
/// industry standards for responsive layouts.
class ScreenBreakpoints {
  ScreenBreakpoints._();

  // Extra small screens (phones in portrait)
  static const double xs = 360.0;

  // Small screens (phones in landscape, small tablets)
  static const double sm = 600.0;

  // Medium screens (tablets)
  static const double md = 960.0;

  // Large screens (small desktops)
  static const double lg = 1280.0;

  // Extra large screens (desktops)
  static const double xl = 1920.0;

  // 2X Extra large screens (large desktops)
  // xxl has no upper limit, starts at xl

  /// Get the screen size enum based on width
  static ScreenSize getScreenSize(double width) {
    if (width < xs) return ScreenSize.xs;
    if (width < sm) return ScreenSize.sm;
    if (width < md) return ScreenSize.md;
    if (width < lg) return ScreenSize.lg;
    if (width < xl) return ScreenSize.xl;
    return ScreenSize.xxl;
  }

  /// Get device type based on width
  static DeviceType getDeviceType(double width) {
    if (width < sm) return DeviceType.mobile;
    if (width < md) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  /// Check if width is mobile
  static bool isMobile(double width) => width < sm;

  /// Check if width is tablet
  static bool isTablet(double width) => width >= sm && width < md;

  /// Check if width is desktop
  static bool isDesktop(double width) => width >= md;

  /// Check if width matches a specific screen size
  static bool matchesScreenSize(double width, ScreenSize size) {
    switch (size) {
      case ScreenSize.xs:
        return width < xs;
      case ScreenSize.sm:
        return width >= xs && width < sm;
      case ScreenSize.md:
        return width >= sm && width < md;
      case ScreenSize.lg:
        return width >= md && width < lg;
      case ScreenSize.xl:
        return width >= lg && width < xl;
      case ScreenSize.xxl:
        return width >= xl;
    }
  }

  /// Get breakpoint value for a screen size
  static double getBreakpoint(ScreenSize size) {
    switch (size) {
      case ScreenSize.xs:
        return 0;
      case ScreenSize.sm:
        return sm;
      case ScreenSize.md:
        return md;
      case ScreenSize.lg:
        return lg;
      case ScreenSize.xl:
        return xl;
      case ScreenSize.xxl:
        return xl; // xxl starts at xl
    }
  }

  /// Get minimum width for a screen size
  static double getMinWidth(ScreenSize size) {
    switch (size) {
      case ScreenSize.xs:
        return 0;
      case ScreenSize.sm:
        return xs;
      case ScreenSize.md:
        return sm;
      case ScreenSize.lg:
        return md;
      case ScreenSize.xl:
        return lg;
      case ScreenSize.xxl:
        return xl;
    }
  }

  /// Get maximum width for a screen size (null for xxl)
  static double? getMaxWidth(ScreenSize size) {
    switch (size) {
      case ScreenSize.xs:
        return xs;
      case ScreenSize.sm:
        return sm;
      case ScreenSize.md:
        return md;
      case ScreenSize.lg:
        return lg;
      case ScreenSize.xl:
        return xl;
      case ScreenSize.xxl:
        return null; // No upper limit
    }
  }
}
