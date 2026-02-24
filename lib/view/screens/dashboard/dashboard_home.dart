import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.error_outline_rounded,
                      size: 64,
                      color: Colors.red.shade400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    provider.errorMessage ?? 'Error loading dashboard',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => provider.refresh(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(AppStrings.retry),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF667EEA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                  ),
                ],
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
                  toolbarHeight: 40,
                  title: Text(
                    AppStrings.dashboard,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  centerTitle: false,
                  titleSpacing: 20,
                ),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats Overview Section
                      StatsOverviewSection(stats: stats),
                      const SizedBox(height: 8),
                      // Revenue Overview Section
                      TodayOverviewSection(stats: stats),
                      const SizedBox(height: 8),
                      // Recent Activity Section
                      RecentActivitySection(provider: provider),
                      const SizedBox(height: 8),
                      // Platform Ads Section
                      const PlatformAdsSection(),
                      const SizedBox(height: 8),
                      // Announcements Section
                      const AnnouncementsSection(),
                      const SizedBox(height: 8),
                      // Quick Actions Card
                      const QuickActionsCard(),
                      const SizedBox(height: 24), // Bottom padding
                    ],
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
