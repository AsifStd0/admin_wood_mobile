import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/product_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/product_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/product_search_filters.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/product_statistics_grid.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class ProductManagementScreen extends StatefulWidget {
  const ProductManagementScreen({super.key});

  @override
  State<ProductManagementScreen> createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  String _searchQuery = '';
  String _sortBy = 'name';

  @override
  void initState() {
    super.initState();
    // Load customize products on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductManagementProvider>().loadCustomizeProductStats();
    });
  }

  // Convert ServiceModel list to Product list
  List<Product> getProducts(ProductManagementProvider provider) {
    return provider.products.map((service) => service.toProduct()).toList();
  }

  List<Product> getFilteredProducts(ProductManagementProvider provider) {
    var filtered = getProducts(provider);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (product) =>
                product.name.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                product.category.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                product.sellerName.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                product.description.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply status filter
    if (provider.currentStatus == 'active') {
      filtered = filtered
          .where((product) => product.isActive && !product.isBlocked)
          .toList();
    } else if (provider.currentStatus == 'inactive') {
      filtered = filtered.where((product) => !product.isActive).toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'price':
          return a.price.compareTo(b.price);
        case 'rating':
          return b.rating.compareTo(a.rating);
        case 'stock':
          return b.stock.compareTo(a.stock);
        case 'date':
          return b.createdAt.compareTo(a.createdAt);
        default:
          return a.name.compareTo(b.name);
      }
    });

    return filtered;
  }

  String _getSortLabel() {
    switch (_sortBy) {
      case 'price':
        return 'Price';
      case 'rating':
        return 'Rating';
      case 'stock':
        return 'Stock';
      case 'date':
        return 'Date';
      default:
        return 'Name';
    }
  }

  // Approve/Reject Product
  void _approveProduct(
    Product product,
    ProductManagementProvider provider,
  ) async {
    // TODO: Implement API call to approve product
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} approved - API integration pending'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    provider.refresh();
  }

  void _rejectProduct(
    Product product,
    ProductManagementProvider provider,
  ) async {
    // TODO: Implement API call to reject product
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} rejected - API integration pending'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    provider.refresh();
  }

  // Block/Unblock Product
  void _toggleBlockProduct(
    Product product,
    ProductManagementProvider provider,
  ) async {
    // TODO: Implement API call to block/unblock product
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} ${product.isBlocked ? 'unblocked' : 'blocked'} - API integration pending',
        ),
        backgroundColor: product.isBlocked ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    provider.refresh();
  }

  void _showProductDetails(
    Product product,
    ProductManagementProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductDetailBottomSheet(
        product: product,
        onStatusToggle: () => _toggleBlockProduct(product, provider),
        onStockUpdate: (newStock) => _updateStock(product, newStock, provider),
      ),
    );
  }

  void _updateStock(
    Product product,
    int newStock,
    ProductManagementProvider provider,
  ) {
    // TODO: Implement API call to update stock
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Stock updated - API integration pending'),
        backgroundColor: Colors.blue,
      ),
    );
    provider.refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Product Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Consumer<ProductManagementProvider>(
          builder: (context, provider, child) {
            // Show loading on initial load
            if (provider.isLoading && provider.products.isEmpty) {
              return _buildLoadingScreen();
            }

            // Show error if no data
            if (provider.errorMessage != null && provider.products.isEmpty) {
              return _buildErrorScreen(provider);
            }

            final products = getProducts(provider);

            return RefreshIndicator(
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Grid
                    ProductStatisticsGrid(
                      provider: provider,
                      products: products,
                    ),
                    const SizedBox(height: 24),

                    // Search and Filters
                    ProductSearchFilters(
                      provider: provider,
                      searchQuery: _searchQuery,
                      currentSort: _sortBy,
                      onSearchChanged: (query) {
                        setState(() => _searchQuery = query);
                      },
                      onSortChanged: (sort) {
                        setState(() => _sortBy = sort);
                      },
                    ),
                    const SizedBox(height: 20),

                    // Products List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Products List
                    _buildProductsList(provider),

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
          Text('Loading products...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(ProductManagementProvider provider) {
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
            onPressed: () => provider.refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildListHeader(ProductManagementProvider provider) {
    return Row(
      children: [
        Text(
          'Products (${getFilteredProducts(provider).length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const Spacer(),
        Text(
          'Sort: ${_getSortLabel()}',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildProductsList(ProductManagementProvider provider) {
    final displayProducts = getFilteredProducts(provider);

    return displayProducts.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayProducts.length,
            itemBuilder: (context, index) {
              final product = displayProducts[index];
              return ProductCard(
                product: product,
                provider: provider,
                onTap: () => _showProductDetails(product, provider),
                onApprove: () => _approveProduct(product, provider),
                onReject: () => _rejectProduct(product, provider),
                onToggleBlock: () => _toggleBlockProduct(product, provider),
                onEdit: () {
                  // TODO: Implement edit functionality
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Edit functionality - Coming soon'),
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No products found',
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
              setState(() {
                _searchQuery = '';
              });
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
