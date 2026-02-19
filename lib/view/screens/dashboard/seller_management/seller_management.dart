import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_search_filters.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_statistics_grid.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/warning_dialog.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class SellerManagementScreen extends StatefulWidget {
  const SellerManagementScreen({super.key});

  @override
  State<SellerManagementScreen> createState() => _SellerManagementScreenState();
}

class _SellerManagementScreenState extends State<SellerManagementScreen> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Load sellers on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SellerManagementProvider>().loadSellerStats();
    });
  }

  // Convert UserModel list to Seller list
  List<Seller> getSellers(SellerManagementProvider provider) {
    return provider.sellers.map((user) => Seller.fromUserModel(user)).toList();
  }

  List<Seller> getFilteredSellers(SellerManagementProvider provider) {
    var filtered = getSellers(provider);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((seller) {
        return seller.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            seller.businessName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            seller.email.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    return filtered;
  }

  void _updateSellerStatus(
    Seller seller,
    bool isActive,
    bool isVerified,
  ) async {
    final provider = context.read<SellerManagementProvider>();

    log('🔄 _updateSellerStatus called');
    log('   Seller: ${seller.businessName} (${seller.id})');
    log('   isActive: $isActive');
    log('   isVerified: $isVerified');

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    final success = await provider.updateSellerStatus(
      seller.id,
      isActive,
      isVerified,
    );

    // Hide loading
    if (mounted) Navigator.pop(context);

    if (success) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${seller.businessName} status updated successfully'),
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
              provider.errorMessage ?? 'Failed to update seller status',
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

  void _issueWarning(Seller seller) {
    showDialog(
      context: context,
      builder: (context) => WarningDialog(
        seller: seller,
        onIssue: (reason, severity) => _addWarning(seller, reason, severity),
      ),
    );
  }

  void _addWarning(Seller seller, String reason, String severity) async {
    // TODO: Implement API call to issue warning
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Warning issued to ${seller.businessName} - API integration pending',
        ),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _showSellerDetails(Seller seller, List<Warning> sellerWarnings) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SellerDetailBottomSheet(
        seller: seller,
        warnings: sellerWarnings,
        onStatusUpdate: (isActive, isVerified) =>
            _updateSellerStatus(seller, isActive, isVerified),
        onIssueWarning: () => _issueWarning(seller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Seller Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Consumer<SellerManagementProvider>(
          builder: (context, provider, child) {
            // Show loading on initial load
            if (provider.isLoading && provider.sellers.isEmpty) {
              return _buildLoadingScreen();
            }

            // Show error if no data
            if (provider.errorMessage != null && provider.sellers.isEmpty) {
              return _buildErrorScreen(provider);
            }

            return RefreshIndicator(
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics
                    SellerStatisticsGrid(provider: provider),
                    const SizedBox(height: 24),

                    // Search and Filters
                    SellerSearchFilters(
                      provider: provider,
                      onSearchChanged: (query) {
                        setState(() => _searchQuery = query);
                      },
                    ),
                    const SizedBox(height: 20),

                    // Sellers List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Sellers List
                    _buildSellersList(provider),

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
          Text('Loading sellers...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(SellerManagementProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading sellers',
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

  Widget _buildListHeader(SellerManagementProvider provider) {
    return Text(
      'Sellers (${getFilteredSellers(provider).length})',
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSellersList(SellerManagementProvider provider) {
    final displaySellers = getFilteredSellers(provider);

    return displaySellers.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displaySellers.length,
            itemBuilder: (context, index) {
              final seller = displaySellers[index];
              // Warnings not available from API yet
              final sellerWarnings = <Warning>[];
              return SellerCard(
                seller: seller,
                warnings: sellerWarnings,
                onTap: () => _showSellerDetails(seller, sellerWarnings),
                onStatusUpdate: null, // Status updates handled in detail sheet
                onIssueWarning: () => _issueWarning(seller),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.people_alt_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No sellers found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
