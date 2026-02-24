import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_provider.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_model.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_card.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_search_filters.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_statistics_grid.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class BuyerManagementScreen extends StatefulWidget {
  const BuyerManagementScreen({super.key});

  @override
  State<BuyerManagementScreen> createState() => _BuyerManagementScreenState();
}

class _BuyerManagementScreenState extends State<BuyerManagementScreen> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Load buyers on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BuyerManagementProvider>().loadBuyerStats();
    });
  }

  // Convert UserModel list to Buyer list
  List<Buyer> getBuyers(BuyerManagementProvider provider) {
    return provider.buyers.map((user) => Buyer.fromUserModel(user)).toList();
  }

  List<Buyer> getFilteredBuyers(BuyerManagementProvider provider) {
    var filtered = getBuyers(provider);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((buyer) {
        return buyer.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            buyer.email.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Note: Status filtering is handled by API (total, active, inactive)
    // Client-side filtering for blocked status if needed
    return filtered;
  }

  void _updateBuyerStatus(Buyer buyer, bool isActive, bool isVerified) async {
    final provider = context.read<BuyerManagementProvider>();

    log('🔄 _updateBuyerStatus called');
    log('   Buyer: ${buyer.name} (${buyer.id})');
    log('   isActive: $isActive');
    log('   isVerified: $isVerified');

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    final success = await provider.updateBuyerStatus(
      buyer.id,
      isActive,
      isVerified,
    );

    // Hide loading
    if (mounted) Navigator.pop(context);

    if (success) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${buyer.name} status updated successfully'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
        // Close bottom sheet after successful update
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              provider.errorMessage ?? 'Failed to update buyer status',
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  void _viewBuyerDetails(Buyer buyer, BuyerManagementProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BuyerDetailBottomSheet(
        buyer: buyer,
        onStatusUpdate: (isActive, isVerified) =>
            _updateBuyerStatus(buyer, isActive, isVerified),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Buyer Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Consumer<BuyerManagementProvider>(
          builder: (context, provider, child) {
            // Show loading on initial load
            if (provider.isLoading && provider.buyers.isEmpty) {
              return _buildLoadingScreen();
            }

            // Show error if no data
            if (provider.errorMessage != null && provider.buyers.isEmpty) {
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
                    // Statistics Cards
                    BuyerStatisticsGrid(provider: provider),
                    const SizedBox(height: 20),

                    // Search and Filters
                    BuyerSearchFilters(
                      provider: provider,
                      onSearchChanged: (query) {
                        setState(() => _searchQuery = query);
                      },
                    ),
                    const SizedBox(height: 20),

                    // Buyers List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Buyers List
                    _buildBuyersList(provider),

                    // Pagination
                    PaginationWidget(provider: provider),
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
          Text('Loading buyers...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(BuyerManagementProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading buyers',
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

  Widget _buildListHeader(BuyerManagementProvider provider) {
    return Row(
      children: [
        Text(
          'Buyers (${getFilteredBuyers(provider).length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        // const Spacer(),
        // PopupMenuButton<String>(
        //   onSelected: (value) {
        //     // TODO: Implement sort functionality
        //   },
        //   itemBuilder: (context) => const [
        //     PopupMenuItem(value: 'name', child: Text('Sort by Name')),
        //     PopupMenuItem(value: 'date', child: Text('Sort by Date')),
        //   ],
        //   icon: Icon(Icons.sort, color: Colors.grey[600]),
        // ),
      ],
    );
  }

  Widget _buildBuyersList(BuyerManagementProvider provider) {
    final displayBuyers = getFilteredBuyers(provider);

    return displayBuyers.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayBuyers.length,
            itemBuilder: (context, index) {
              final buyer = displayBuyers[index];
              return BuyerCard(
                buyer: buyer,
                onTap: () => _viewBuyerDetails(buyer, provider),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.people_outline, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No buyers found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() => _searchQuery = '');
            },
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('Reset Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
