/// ============================================
/// RESPONSIVE UTILITIES USAGE EXAMPLES
/// ============================================
///
/// This file contains examples of how to use all responsive utilities.
/// Copy and adapt these examples to your widgets.

import 'package:flutter/material.dart' hide OrientationBuilder;

import 'orientation_utils.dart';
import 'responsive_builder.dart' hide OrientationResponsiveBuilder;
import 'responsive_constants.dart';
import 'responsive_utils.dart';
import 'responsive_utils_data.dart' hide ResponsiveNumExtension;
import 'responsive_values.dart';
import 'responsive_widgets.dart';
import 'screen_breakpoints.dart';

// ============================================
// 1. SCREEN BREAKPOINTS & DEVICE TYPE
// ============================================

void exampleScreenBreakpoints(BuildContext context) {
  // Get device type
  // ignore: unused_local_variable
  final deviceType = ResponsiveUtils.getDeviceType(context);
  // Returns: DeviceType.mobile, DeviceType.tablet, or DeviceType.desktop

  // Get screen size
  // ignore: unused_local_variable
  final screenSize = ResponsiveUtils.getScreenSize(context);
  // Returns: ScreenSize.xs, sm, md, lg, xl, or xxl

  // Check device type
  if (ResponsiveUtils.isMobile(context)) {
    // Mobile-specific code
  }

  if (ResponsiveUtils.isTablet(context)) {
    // Tablet-specific code
  }

  if (ResponsiveUtils.isDesktop(context)) {
    // Desktop-specific code
  }

  // Check screen size
  if (ResponsiveUtils.matchesScreenSize(context, ScreenSize.lg)) {
    // Large screen code
  }
}

// ============================================
// 2. RESPONSIVE VALUES (BuildContext Extensions)
// ============================================

Widget exampleResponsiveValues(BuildContext context) {
  return Column(
    children: [
      // Responsive padding
      Container(
        padding: context.responsivePadding(all: 16, tablet: 24, desktop: 32),
        child: Text('Responsive Padding'),
      ),

      // Responsive margin
      Container(
        margin: context.responsiveMargin(all: 16, tablet: 24, desktop: 32),
        child: Text('Responsive Margin'),
      ),

      // Responsive font size
      Text(
        'Responsive Text',
        style: TextStyle(
          fontSize: context.responsiveFontSizeByBreakpoint(
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
        ),
      ),

      // Responsive width/height percentage
      Container(
        width: context.widthPercent(50), // 50% of screen width
        height: context.heightPercent(30), // 30% of screen height
        child: Text('Responsive Container'),
      ),

      // Responsive value (any type)
      Container(
        width: context.responsiveValue(
          mobile: 100.0,
          tablet: 200.0,
          desktop: 300.0,
        ),
        child: Text('Responsive Width'),
      ),

      // Responsive value by screen size
      Container(
        padding: EdgeInsets.all(
          context.responsiveValueBySize(
            xs: 8.0,
            sm: 12.0,
            md: 16.0,
            lg: 20.0,
            xl: 24.0,
            xxl: 32.0,
          ),
        ),
        child: Text('Responsive by Size'),
      ),
    ],
  );
}

// ============================================
// 3. NUM EXTENSIONS (Quick Responsive Sizing)
// ============================================

Widget exampleNumExtensions(BuildContext context) {
  return Column(
    children: [
      // Width percentage
      Container(
        width: 50.w(context), // 50% of screen width
        child: Text('50% Width'),
      ),

      // Height percentage
      Container(
        height: 30.h(context), // 30% of screen height
        child: Text('30% Height'),
      ),

      // Responsive font size
      Text('Responsive Font', style: TextStyle(fontSize: 16.sp(context))),

      // Responsive radius
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r(context)),
        ),
        child: Text('Rounded Container'),
      ),

      // Responsive with device type (using ResponsiveValue class)
      Container(
        width: ResponsiveValue<double>(
          mobile: 80.0,
          tablet: 120.0,
          desktop: 150.0,
        ).value(context),
        child: Text('Device-based Width'),
      ),

      // Responsive by screen size (using ResponsiveValueBySize class)
      Container(
        padding: EdgeInsets.all(
          ResponsiveValueBySize<double>(
            xs: 8.0,
            sm: 12.0,
            md: 16.0,
            lg: 20.0,
            xl: 24.0,
            xxl: 32.0,
          ).value(context),
        ),
        child: Text('Size-based Padding'),
      ),

      // Scale based on base width (using context.responsiveValueBySize)
      Container(
        width: context.responsiveValueBySize(
          xs: 150.0,
          sm: 175.0,
          md: 200.0,
          lg: 225.0,
          xl: 250.0,
          xxl: 275.0,
        ),
        child: Text('Scaled Width'),
      ),
    ],
  );
}

// ============================================
// 4. RESPONSIVE WIDGETS
// ============================================

Widget exampleResponsiveWidgets(BuildContext context) {
  return Column(
    children: [
      // ResponsiveContainer - Different widgets for different devices
      ResponsiveContainer(
        mobile: Container(width: double.infinity, child: Text('Mobile Layout')),
        tablet: Row(
          children: [
            Expanded(child: Text('Tablet Left')),
            Expanded(child: Text('Tablet Right')),
          ],
        ),
        desktop: Row(
          children: [
            Expanded(child: Text('Desktop Col 1')),
            Expanded(child: Text('Desktop Col 2')),
            Expanded(child: Text('Desktop Col 3')),
          ],
        ),
      ),

      // ResponsiveRow - Row with responsive spacing
      ResponsiveRow(
        children: [Icon(Icons.home), Icon(Icons.search), Icon(Icons.settings)],
        responsiveSpacing: ResponsiveSpacing(
          mobile: 8,
          tablet: 16,
          desktop: 24,
        ),
      ),

      // ResponsiveColumn - Column with responsive spacing
      ResponsiveColumn(
        children: [Text('Item 1'), Text('Item 2'), Text('Item 3')],
        spacing: 12, // Or use responsiveSpacing
      ),

      // ResponsiveGridView - Grid with responsive columns
      ResponsiveGridView(
        mobile: 2, // 2 columns on mobile
        tablet: 3, // 3 columns on tablet
        desktop: 4, // 4 columns on desktop
        children: List.generate(
          10,
          (index) => Container(
            color: Colors.blue,
            child: Center(child: Text('Item $index')),
          ),
        ),
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),

      // AdaptiveLayout - Same as ResponsiveContainer
      AdaptiveLayout(
        mobile: Text('Mobile View'),
        tablet: Text('Tablet View'),
        desktop: Text('Desktop View'),
      ),

      // ConditionalVisibility - Show/hide based on device
      ConditionalVisibility(
        showOn: [DeviceType.mobile, DeviceType.tablet],
        child: Text('Hidden on Desktop'),
      ),

      ConditionalVisibility(
        hideOn: [DeviceType.mobile],
        child: Text('Hidden on Mobile Only'),
      ),

      ConditionalVisibility(
        showOnSize: [ScreenSize.lg, ScreenSize.xl, ScreenSize.xxl],
        child: Text('Only on Large Screens'),
      ),
    ],
  );
}

// ============================================
// 5. RESPONSIVE BUILDERS
// ============================================

Widget exampleResponsiveBuilders(BuildContext context) {
  return Column(
    children: [
      // ResponsiveBuilder - Get screen size and device type
      ResponsiveBuilder(
        builder: (context, screenSize, deviceType) {
          return Text('Screen: $screenSize, Device: $deviceType');
        },
      ),

      // DeviceTypeBuilder - Build based on device type
      DeviceTypeBuilder(
        builder: (context, deviceType) {
          switch (deviceType) {
            case DeviceType.mobile:
              return Text('Mobile Layout');
            case DeviceType.tablet:
              return Text('Tablet Layout');
            case DeviceType.desktop:
              return Text('Desktop Layout');
          }
        },
      ),

      // ScreenSizeBuilder - Build based on screen size
      ScreenSizeBuilder(
        builder: (context, screenSize) {
          return Text('Current Size: $screenSize');
        },
      ),

      // OrientationResponsiveBuilder - Build based on orientation
      OrientationResponsiveBuilder(
        builder: (context, orientation) {
          return orientation == Orientation.portrait
              ? Text('Portrait Mode')
              : Text('Landscape Mode');
        },
      ),

      // ResponsiveInfoBuilder - Get all responsive info
      ResponsiveInfoBuilder(
        builder: (context, info) {
          return Column(
            children: [
              Text('Width: ${info.width}'),
              Text('Height: ${info.height}'),
              Text('Device: ${info.deviceType}'),
              Text('Orientation: ${info.orientation}'),
              Text('Aspect Ratio: ${info.aspectRatio}'),
              Text('Dark Mode: ${info.isDarkMode}'),
            ],
          );
        },
      ),
    ],
  );
}

// ============================================
// 6. ORIENTATION UTILITIES
// ============================================

Widget exampleOrientationUtils(BuildContext context) {
  return Column(
    children: [
      // Check orientation
      if (context.isPortrait) Text('Portrait Mode') else Text('Landscape Mode'),

      // OrientationBuilder - Different widgets for orientations
      OrientationBuilder(
        portrait: Column(
          children: [Text('Portrait Layout'), Text('Stacked vertically')],
        ),
        landscape: Row(
          children: [
            Expanded(child: Text('Landscape Layout')),
            Expanded(child: Text('Side by side')),
          ],
        ),
      ),

      // OrientationResponsiveBuilder - Builder pattern
      OrientationResponsiveBuilder(
        builder: (context, orientation) {
          return Container(
            width: orientation == Orientation.portrait
                ? context.widthPercent(100)
                : context.widthPercent(50),
            child: Text('Adaptive Width'),
          );
        },
      ),

      // Get dimensions
      Text('Shorter: ${context.shorterDimension}'),
      Text('Longer: ${context.longerDimension}'),
      Text('Aspect Ratio: ${context.aspectRatio}'),
    ],
  );
}

// ============================================
// 7. RESPONSIVE UTILS (Static Methods)
// ============================================

void exampleResponsiveUtilsMethods(BuildContext context) {
  // Screen dimensions
  // ignore: unused_local_variable
  final width = ResponsiveUtils.width(context);
  // ignore: unused_local_variable
  final height = ResponsiveUtils.height(context);
  // ignore: unused_local_variable
  final size = ResponsiveUtils.size(context);

  // Device info
  // ignore: unused_local_variable
  final deviceType = ResponsiveUtils.getDeviceType(context);
  // ignore: unused_local_variable
  final screenSize = ResponsiveUtils.getScreenSize(context);
  // ignore: unused_local_variable
  final orientation = ResponsiveUtils.getOrientation(context);

  // Safe areas
  // ignore: unused_local_variable
  final statusBarHeight = ResponsiveUtils.statusBarHeight(context);
  // ignore: unused_local_variable
  final bottomPadding = ResponsiveUtils.bottomPadding(context);
  // ignore: unused_local_variable
  final padding = ResponsiveUtils.padding(context);

  // Keyboard
  // ignore: unused_local_variable
  final isKeyboardVisible = ResponsiveUtils.isKeyboardVisible(context);
  // ignore: unused_local_variable
  final keyboardHeight = ResponsiveUtils.keyboardHeight(context);

  // Theme
  // ignore: unused_local_variable
  final isDarkMode = ResponsiveUtils.isDarkMode(context);
  // ignore: unused_local_variable
  final brightness = ResponsiveUtils.platformBrightness(context);

  // Calculations
  // ignore: unused_local_variable
  final width50 = ResponsiveUtils.widthPercent(context, 50);
  // ignore: unused_local_variable
  final height30 = ResponsiveUtils.heightPercent(context, 30);
  // ignore: unused_local_variable
  final fontSize = ResponsiveUtils.responsiveFontSize(context, 16);

  // Responsive values
  // ignore: unused_local_variable
  final value = ResponsiveUtils.responsiveValue(
    context,
    mobile: 1,
    tablet: 2,
    desktop: 3,
  );
}

// ============================================
// 8. RESPONSIVE VALUE CLASSES
// ============================================

Widget exampleResponsiveValueClasses(BuildContext context) {
  // ResponsiveValue - For device types
  final paddingValue = ResponsiveValue<double>(
    mobile: 16.0,
    tablet: 24.0,
    desktop: 32.0,
  );

  // ResponsiveValueBySize - For screen sizes
  final fontSizeValue = ResponsiveValueBySize<double>(
    xs: 12.0,
    sm: 14.0,
    md: 16.0,
    lg: 18.0,
    xl: 20.0,
    xxl: 22.0,
  );

  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(paddingValue.value(context)),
        child: Text('Responsive Padding'),
      ),
      Text(
        'Responsive Font',
        style: TextStyle(fontSize: fontSizeValue.value(context)),
      ),
    ],
  );
}

// ============================================
// 9. RESPONSIVE CONFIG (Default Values)
// ============================================

void exampleResponsiveConfig(BuildContext context) {
  final deviceType = ResponsiveUtils.getDeviceType(context);

  // Get default values
  // ignore: unused_local_variable
  final defaultFontSize = ResponsiveConfig.getDefaultFontSize(deviceType);
  // ignore: unused_local_variable
  final defaultPadding = ResponsiveConfig.getDefaultPadding(deviceType);
  // ignore: unused_local_variable
  final defaultMargin = ResponsiveConfig.getDefaultMargin(deviceType);
  // ignore: unused_local_variable
  final defaultSpacing = ResponsiveConfig.getDefaultSpacing(deviceType);
  // ignore: unused_local_variable
  final defaultIconSize = ResponsiveConfig.getDefaultIconSize(deviceType);
  // ignore: unused_local_variable
  final defaultRadius = ResponsiveConfig.getDefaultBorderRadius(deviceType);
}

// ============================================
// 10. COMPLETE EXAMPLE - Real World Usage
// ============================================

class ExampleResponsiveScreen extends StatelessWidget {
  const ExampleResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Responsive Example')),
      body: ResponsiveBuilder(
        builder: (context, screenSize, deviceType) {
          return SingleChildScrollView(
            padding: context.responsivePadding(
              all: 16,
              tablet: 24,
              desktop: 32,
            ),
            child: ResponsiveColumn(
              children: [
                // Header with responsive font
                Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: context.responsiveFontSizeByBreakpoint(
                      mobile: 24,
                      tablet: 32,
                      desktop: 40,
                    ),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 16.h(context)),

                // Responsive grid
                ResponsiveGridView(
                  mobile: 1,
                  tablet: 2,
                  desktop: 3,
                  children: List.generate(
                    6,
                    (index) => Card(
                      child: Padding(
                        padding: EdgeInsets.all(16.r(context)),
                        child: Column(
                          children: [
                            Icon(
                              Icons.star,
                              size: ResponsiveConfig.getDefaultIconSize(
                                deviceType,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Item $index',
                              style: TextStyle(fontSize: 14.sp(context)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24.h(context)),

                // Conditional content
                ConditionalVisibility(
                  showOn: [DeviceType.tablet, DeviceType.desktop],
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(16.r(context)),
                      child: Text('This is only visible on tablet and desktop'),
                    ),
                  ),
                ),

                // Orientation aware layout
                OrientationBuilder(
                  portrait: Column(
                    children: [
                      Text('Portrait Layout'),
                      Text('Content stacked vertically'),
                    ],
                  ),
                  landscape: Row(
                    children: [
                      Expanded(child: Text('Landscape Layout')),
                      Expanded(child: Text('Content side by side')),
                    ],
                  ),
                ),
              ],
              responsiveSpacing: ResponsiveSpacing(
                mobile: 8,
                tablet: 12,
                desktop: 16,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============================================
// 11. APP RESPONSIVE CONSTANTS (App-Wide Usage)
// ============================================

Widget exampleAppResponsiveConstants(BuildContext context) {
  return Column(
    children: [
      // Font Sizes
      Text(
        'Heading 1',
        style: TextStyle(
          fontSize: AppResponsive.fontSize(context, AppFontSize.h1),
        ),
      ),
      Text(
        'Body Text',
        style: TextStyle(
          fontSize: AppResponsive.fontSize(context, AppFontSize.bodyLarge),
        ),
      ),

      // Padding
      Container(
        padding: AppResponsive.padding(context, AppPadding.medium),
        child: Text('Container with responsive padding'),
      ),

      // Margin
      Container(
        margin: AppResponsive.margin(context, AppMargin.large),
        child: Text('Container with responsive margin'),
      ),

      // Spacing (for SizedBox)
      SizedBox(height: AppResponsive.spacing(context, AppSpacing.large)),

      // Border Radius
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            AppResponsive.radius(context, AppRadius.medium),
          ),
        ),
        child: Text('Rounded Container'),
      ),

      // Icon Size
      Icon(
        Icons.home,
        size: AppResponsive.iconSize(context, AppIconSize.medium),
      ),

      // Button Height
      SizedBox(
        height: AppResponsive.buttonHeight(context, AppButtonHeight.medium),
        child: ElevatedButton(onPressed: () {}, child: Text('Button')),
      ),

      // Container Max Width
      Container(
        constraints: BoxConstraints(
          maxWidth: AppResponsive.containerMaxWidth(context),
        ),
        child: Text('Centered Container'),
      ),

      // Custom Font Size
      Text(
        'Custom Size',
        style: TextStyle(
          fontSize: AppResponsive.fontSizeCustom(
            context,
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
        ),
      ),

      // Custom Padding
      Container(
        padding: AppResponsive.paddingCustom(
          context,
          all: 16,
          tablet: 24,
          desktop: 32,
        ),
        child: Text('Custom Padding'),
      ),
    ],
  );
}

// ============================================
// 12. QUICK REFERENCE
// ============================================

/*
QUICK REFERENCE GUIDE:

1. Check Device Type:
   - ResponsiveUtils.isMobile(context)
   - ResponsiveUtils.isTablet(context)
   - ResponsiveUtils.isDesktop(context)

2. Responsive Padding:
   - context.responsivePadding(all: 16, tablet: 24, desktop: 32)

3. Responsive Font:
   - context.responsiveFontSizeByBreakpoint(mobile: 14, tablet: 16, desktop: 18)
   - 16.sp(context)

4. Responsive Width/Height:
   - context.widthPercent(50)
   - context.heightPercent(30)
   - 50.w(context)
   - 30.h(context)

5. Responsive Widgets:
   - ResponsiveContainer(mobile: ..., tablet: ..., desktop: ...)
   - ResponsiveGridView(mobile: 2, tablet: 3, desktop: 4, children: ...)
   - ConditionalVisibility(showOn: [DeviceType.mobile], child: ...)

6. Responsive Builders:
   - ResponsiveBuilder(builder: (context, screenSize, deviceType) => ...)
   - DeviceTypeBuilder(builder: (context, deviceType) => ...)
   - OrientationResponsiveBuilder(builder: (context, orientation) => ...)

7. Orientation:
   - context.isPortrait
   - context.isLandscape
   - OrientationBuilder(portrait: ..., landscape: ...)

8. Quick Sizing:
   - 16.sp(context) - Font size
   - 50.w(context) - Width percentage
   - 30.h(context) - Height percentage
   - 12.r(context) - Border radius

9. App-Wide Responsive Constants (Recommended):
   - AppResponsive.fontSize(context, AppFontSize.h1)
   - AppResponsive.padding(context, AppPadding.medium)
   - AppResponsive.spacing(context, AppSpacing.large)
   - AppResponsive.radius(context, AppRadius.medium)
   - AppResponsive.iconSize(context, AppIconSize.medium)
   - AppResponsive.buttonHeight(context, AppButtonHeight.medium)
   - AppResponsive.containerMaxWidth(context)
*/
