import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/Responsive/responsive_constants.dart';
import 'package:wood_service_admin/Responsive/responsive_utils.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/announcements_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/platform_ads_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/quick_actions_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/recent_activity_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/stats_overview_section.dart';
import 'package:wood_service_admin/view/screens/dashboard/widgets/today_overview_section.dart';
import 'package:wood_service_admin/view_model/dashboard_provider.dart';

class DashboardHomeScreen extends StatefulWidget {
  const DashboardHomeScreen({super.key});

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load dashboard data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboardStats();
    });
  }

  /// Helper method to get stats from provider
  Map<String, dynamic> _getStats(DashboardProvider provider) {
    final stats = provider.dashboardStats;
    if (stats == null) {
      // Return default values if stats not loaded yet
      return {
        'totalRevenue': 0.0,
        'activeSellers': 0,
        'totalBuyers': 0,
        'totalOrders': 0,
        'totalProducts': 0,
        'pendingOrders': 0,
        'pendingSellers': 0,
        'customProducts': 0,
        'readyProducts': 0,
      };
    }

    return {
      'totalRevenue': stats.revenue.total,
      'activeSellers': stats.users.sellers,
      'totalBuyers': stats.users.buyers,
      'totalOrders': stats.orders.total,
      'totalProducts': stats.services.total,
      'pendingOrders': stats.orders.pending,
      'pendingSellers': 0, // Not available in API, keeping 0
      'customProducts': stats.services.customizeProducts,
      'readyProducts': stats.services.readyProducts,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          // Show loading only on initial load
          if (provider.isLoading && provider.dashboardStats == null) {
            return const Center(
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF667EEA)),
              ),
            );
          }

          // Show error only if no data exists
          if (provider.errorMessage != null &&
              provider.dashboardStats == null) {
            return Center(
              child: Padding(
                padding: AppResponsive.paddingCustom(
                  context,
                  all: 24,
                  tablet: 32,
                  desktop: 40,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: AppResponsive.padding(context, AppPadding.large),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.error_outline_rounded,
                        size: AppResponsive.iconSize(
                          context,
                          AppIconSize.extraLarge,
                        ),
                        color: Colors.red.shade400,
                      ),
                    ),
                    SizedBox(
                      height: AppResponsive.spacing(context, AppSpacing.large),
                    ),
                    Text(
                      provider.errorMessage ?? 'Error loading dashboard',
                      style: TextStyle(
                        fontSize: AppResponsive.fontSize(
                          context,
                          AppFontSize.bodyLarge,
                        ),
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: AppResponsive.spacing(context, AppSpacing.large),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => provider.refresh(),
                      icon: Icon(
                        Icons.refresh_rounded,
                        size: AppResponsive.iconSize(
                          context,
                          AppIconSize.medium,
                        ),
                      ),
                      label: Text(AppStrings.retry),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF667EEA),
                        foregroundColor: Colors.white,
                        padding: AppResponsive.paddingCustom(
                          context,
                          horizontal: 24,
                          vertical: 14,
                          tablet: 16,
                          desktop: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppResponsive.radius(context, AppRadius.medium),
                          ),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final stats = _getStats(provider);

          return RefreshIndicator(
            onRefresh: () => provider.refresh(),
            color: const Color(0xFF667EEA),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // Modern Header
                SliverAppBar(
                  expandedHeight: 0,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  toolbarHeight: ResponsiveUtils.responsiveValue(
                    context,
                    mobile: 56.0,
                    tablet: 60.0,
                    desktop: 64.0,
                  ),
                  title: Text(
                    AppStrings.dashboard,
                    style: TextStyle(
                      fontSize: AppResponsive.fontSize(context, AppFontSize.h2),
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  centerTitle: false,
                  titleSpacing: AppResponsive.spacing(
                    context,
                    AppSpacing.medium,
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: AppResponsive.paddingCustom(
                      context,
                      horizontal: 0,
                      vertical: 0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Stats Overview Section
                        StatsOverviewSection(stats: stats),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.small,
                          ),
                        ),
                        // Revenue Overview Section
                        TodayOverviewSection(stats: stats),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.small,
                          ),
                        ),
                        // Recent Activity Section
                        RecentActivitySection(provider: provider),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.small,
                          ),
                        ),
                        // Platform Ads Section
                        const PlatformAdsSection(),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.small,
                          ),
                        ),
                        // Announcements Section
                        const AnnouncementsSection(),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.small,
                          ),
                        ),
                        // Quick Actions Card
                        const QuickActionsCard(),
                        SizedBox(
                          height: AppResponsive.spacing(
                            context,
                            AppSpacing.large,
                          ),
                        ), // Bottom padding
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
