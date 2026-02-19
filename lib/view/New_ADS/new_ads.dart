import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_model.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_card.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/New_ADS/new_ads_provider.dart';
import 'package:wood_service_admin/view/New_ADS/widgets/ads_filter_chips.dart';
import 'package:wood_service_admin/view/New_ADS/widgets/create_ad_dialog.dart';
import 'package:wood_service_admin/view/New_ADS/widgets/edit_ad_dialog.dart';
import 'package:wood_service_admin/view/New_ADS/widgets/product_ad_card.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class NewAds extends StatefulWidget {
  const NewAds({super.key});

  @override
  State<NewAds> createState() => _NewAdsState();
}

class _NewAdsState extends State<NewAds> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Load data on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<NewAdsProvider>();
      provider.loadProducts();
      // Load only pending advertisements by default (seller requests that need admin response)
      provider.loadAdvertisements(
        status: 'pending',
        isActive: null,
        updateIsActive: true,
        updateStatus: true,
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<ServiceModel> getFilteredProducts(NewAdsProvider provider) {
    var filtered = provider.products;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((product) {
        return product.title.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            product.category.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            product.sellerId.name.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            product.shortDescription.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            );
      }).toList();
    }

    return filtered;
  }

  void _showCreateAdDialog(ServiceModel product) {
    showDialog(
      context: context,
      builder: (context) => CreateAdDialog(
        product: product,
        onCreated: () {
          final provider = context.read<NewAdsProvider>();
          provider.loadAdvertisements(
            status: null,
            isActive: null,
            updateIsActive: true,
            updateStatus: true,
          );
        },
      ),
    );
  }

  void _showAdvertisementDetails(Advertisement advertisement) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AdvertisementDetailBottomSheet(
        advertisement: advertisement,
        onEdit: () {
          Navigator.pop(context);
          _showEditDialog(advertisement);
        },
        onDelete: () {
          Navigator.pop(context);
          _deleteAdvertisement(advertisement);
        },
        onApprove: (id, position) async {
          final provider = context.read<NewAdsProvider>();
          return await provider.approveAdvertisement(
            id: id,
            position: position,
          );
        },
        onReject: (id, reason) async {
          final provider = context.read<NewAdsProvider>();
          return await provider.rejectAdvertisement(id: id, reason: reason);
        },
        onDeleteCallback: (id) async {
          final provider = context.read<NewAdsProvider>();
          return await provider.deleteAdvertisement(id);
        },
      ),
    );
  }

  void _showEditDialog(Advertisement advertisement) {
    showDialog(
      context: context,
      builder: (context) => EditAdDialog(
        advertisement: advertisement,
        onUpdated: () {
          final provider = context.read<NewAdsProvider>();
          provider.loadAdvertisements(
            status: null,
            isActive: null,
            updateIsActive: true,
            updateStatus: true,
          );
        },
      ),
    );
  }

  void _deleteAdvertisement(Advertisement advertisement) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Advertisement'),
        content: const Text(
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
      final provider = context.read<NewAdsProvider>();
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
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Advertisement Management',
        showBackButton: true,
      ),
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Tab Bar
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: const [
                Tab(text: 'Products', icon: Icon(Icons.inventory_2)),
                Tab(text: 'Advertisements', icon: Icon(Icons.ads_click)),
              ],
            ),
          ),
          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildProductsTab(), _buildAdvertisementsTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTab() {
    return Consumer<NewAdsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingProducts && provider.products.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Loading products...'),
              ],
            ),
          );
        }

        if (provider.errorMessage != null && provider.products.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                const SizedBox(height: 16),
                Text(
                  provider.errorMessage ?? 'Error loading products',
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => provider.loadProducts(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final filteredProducts = getFilteredProducts(provider);

        return RefreshIndicator(
          onRefresh: () => provider.loadProducts(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                // i want full container border show also with search icon and clear icon ok now start
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 16),
                        child: Icon(Icons.search, color: Colors.grey, size: 20),
                      ),
                      Expanded(
                        child: TextFormField(
                          onChanged: (value) {
                            setState(() => _searchQuery = value);
                          },

                          decoration: const InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            hintText: 'Search products...',
                            // border: InputBorder.none,
                            // border: OutlineInputBorder(
                            //   borderSide: BorderSide.none,
                            // ),

                            // contentPadding: EdgeInsets.symmetric(
                            //   horizontal: 12,
                            // ),
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      if (_searchQuery.isNotEmpty)
                        IconButton(
                          icon: const Icon(
                            Icons.clear,
                            size: 18,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(() => _searchQuery = ''),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Products Header
                Text(
                  'Seller Products (${filteredProducts.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                // Products Grid
                if (filteredProducts.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No products found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Try adjusting your search',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.58,
                        ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return ProductAdCard(
                        product: product,
                        onTap: () => _showCreateAdDialog(product),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAdvertisementsTab() {
    return Consumer<NewAdsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingAds && provider.advertisements.isEmpty) {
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

        return RefreshIndicator(
          onRefresh: () => provider.refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Filters
                AdsFilterChips(provider: provider),
                const SizedBox(height: 20),
                // Advertisements Header
                Text(
                  'Seller Requests (${provider.advertisements.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (provider.currentStatus == 'pending')
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Pending requests that need your response',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                // Advertisements List
                if (provider.advertisements.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.ads_click,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            provider.currentStatus == 'pending'
                                ? 'No pending requests'
                                : 'No advertisements found',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            provider.currentStatus == 'pending'
                                ? 'All seller requests have been processed'
                                : 'Create ads from the Products tab',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...provider.advertisements.map((adModel) {
                    final ad = adModel.toAdvertisement();
                    return AdvertisementCard(
                      advertisement: ad,
                      onTap: () => _showAdvertisementDetails(ad),
                    );
                  }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
