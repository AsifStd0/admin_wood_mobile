import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_model.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_provider.dart';
import 'package:wood_service_admin/view/Admin_ADS/create_advertisement_screen.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_card.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_search_filters.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class AdminAdsScreenNew extends StatefulWidget {
  const AdminAdsScreenNew({super.key});

  @override
  State<AdminAdsScreenNew> createState() => _AdminAdsScreenNewState();
}

class _AdminAdsScreenNewState extends State<AdminAdsScreenNew> {
  @override
  void initState() {
    super.initState();
    // Load advertisements on init - load all (no filters)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<AdvertisementProvider>();
      provider.loadAdvertisements(
        status: null,
        isActive: null,
        updateIsActive: true,
        updateStatus: true,
      );
    });
  }

  // Convert AdvertisementModel list to Advertisement list
  List<Advertisement> getAdvertisements(AdvertisementProvider provider) {
    return provider.advertisements
        .map((advertisementModel) => advertisementModel.toAdvertisement())
        .toList();
  }

  List<Advertisement> getFilteredAdvertisements(
    AdvertisementProvider provider,
  ) {
    var filtered = getAdvertisements(provider);

    // Sort by date (newest first)
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return filtered;
  }

  void _showAdvertisementDetails(
    Advertisement advertisement,
    AdvertisementProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AdvertisementDetailBottomSheet(
        advertisement: advertisement,
        onEdit: () => _editAdvertisement(advertisement, provider),
        onDelete: () => _deleteAdvertisement(advertisement, provider),
      ),
    );
  }

  void _editAdvertisement(
    Advertisement advertisement,
    AdvertisementProvider provider,
  ) async {
    // Navigate to edit screen (reuse create screen)
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CreateAdvertisementScreen(advertisementId: advertisement.id),
      ),
    );

    if (result == true) {
      provider.refresh();
    }
  }

  void _deleteAdvertisement(
    Advertisement advertisement,
    AdvertisementProvider provider,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Advertisement'),
        content: Text(
          'Are you sure you want to delete this advertisement? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final success = await provider.deleteAdvertisement(advertisement.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Advertisement deleted successfully'
                  : 'Failed to delete advertisement',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Advertisement ', showBackButton: true),
      backgroundColor: Colors.grey[50],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateAdvertisementScreen(),
            ),
          );

          if (result == true && mounted) {
            context.read<AdvertisementProvider>().refresh();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('New Advertisement'),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Consumer<AdvertisementProvider>(
          builder: (context, provider, child) {
            // Show loading only on initial load
            final hasLoadedBefore = provider.advertisementList != null;
            if (provider.isLoading && !hasLoadedBefore) {
              return _buildLoadingScreen();
            }

            // Show error if no data and there's an error message
            if (provider.errorMessage != null &&
                provider.advertisements.isEmpty &&
                !provider.isLoading) {
              return _buildErrorScreen(provider);
            }

            return RefreshIndicator(
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search and Filters
                    AdvertisementSearchFilters(provider: provider),
                    const SizedBox(height: 20),

                    // Advertisements List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Advertisements List
                    _buildAdvertisementsList(provider),

                    // Pagination
                    AdvertisementPaginationWidget(provider: provider),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading advertisements...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(AdvertisementProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading advertisements',
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => provider.refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildListHeader(AdvertisementProvider provider) {
    return Row(
      children: [
        Text(
          'Advertisements (${getFilteredAdvertisements(provider).length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAdvertisementsList(AdvertisementProvider provider) {
    final filtered = getFilteredAdvertisements(provider);

    if (filtered.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.ads_click, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'No advertisements found',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: filtered.map((advertisement) {
        return AdvertisementCard(
          advertisement: advertisement,
          onTap: () => _showAdvertisementDetails(advertisement, provider),
        );
      }).toList(),
    );
  }
}
