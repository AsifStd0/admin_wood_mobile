import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class ProductManagementScreen extends StatefulWidget {
  @override
  _ProductManagementScreenState createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  @override
  void initState() {
    super.initState();
    // Load products on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductManagementProvider>().loadReadyProductStats();
    });
  }

  // Convert ServiceModel list to Product list
  List<Product> getProducts(ProductManagementProvider provider) {
    return provider.products.map((service) => service.toProduct()).toList();
  }

  List<Product> products = [];

  String filter = 'All';
  String searchQuery = '';
  String _sortBy = 'name';

  List<Product> getFilteredProducts(ProductManagementProvider provider) {
    var filtered = getProducts(provider);

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (product) =>
                product.name.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.category.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.sellerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.description.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply status filter
    if (filter == 'Active') {
      filtered = filtered
          .where((product) => product.isActive && !product.isBlocked)
          .toList();
    } else if (filter == 'Inactive') {
      filtered = filtered.where((product) => !product.isActive).toList();
    } else if (filter == 'Out of Stock') {
      filtered = filtered.where((product) => product.stock == 0).toList();
    } else if (filter == 'Low Stock') {
      filtered = filtered
          .where((product) => product.stock > 0 && product.stock <= 10)
          .toList();
    } else if (filter == 'Pending') {
      filtered = filtered
          .where((product) => !product.isApproved && !product.isBlocked)
          .toList();
    } else if (filter == 'Blocked') {
      filtered = filtered.where((product) => product.isBlocked).toList();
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

  // Edit Product
  void _editProduct(Product product, ProductManagementProvider provider) {
    showDialog(
      context: context,
      builder: (context) => ProductEditDialog(
        product: product,
        onSave: (updatedProduct) {
          // TODO: Implement API call to update product
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${updatedProduct.name} updated - API integration pending',
              ),
              backgroundColor: Colors.blue,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          );
          provider.refresh();
        },
      ),
    );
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

            return RefreshIndicator(
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Cards Grid
                    _buildStatisticsGrid(provider),
                    const SizedBox(height: 24),

                    // Search and Filters Row
                    _buildSearchAndFilters(provider),
                    const SizedBox(height: 20),

                    // Products List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Products List
                    _buildProductsList(provider),

                    // Pagination
                    if (provider.pagination != null &&
                        provider.pagination!.pages > 1)
                      _buildPagination(provider),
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

  Widget _buildStatisticsGrid(ProductManagementProvider provider) {
    final counts = provider.counts;
    final totalProducts = counts?.total ?? 0;
    final activeProducts = counts?.active ?? 0;
    final inactiveProducts = counts?.inactive ?? 0;
    final productList = getProducts(provider);
    final lowStockProducts = productList
        .where((p) => p.stock > 0 && p.stock <= 10)
        .length;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildAdvancedStatCard(
          'Total Products',
          totalProducts.toString(),
          Icons.inventory_2_outlined,
          Colors.blue,
          'All ready products',
        ),
        _buildAdvancedStatCard(
          'Active',
          activeProducts.toString(),
          Icons.check_circle_outline,
          Colors.green,
          'Active products',
        ),
        _buildAdvancedStatCard(
          'Inactive',
          inactiveProducts.toString(),
          Icons.pause_circle_outline,
          Colors.orange,
          'Inactive products',
        ),
        _buildAdvancedStatCard(
          'Low Stock',
          lowStockProducts.toString(),
          Icons.warning_amber,
          Colors.red,
          'Needs restocking',
        ),
      ],
    );
  }

  Widget _buildAdvancedStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              SizedBox(width: 15),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(ProductManagementProvider provider) {
    return Column(
      children: [
        // Search Bar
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
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey[400], size: 20),
              ),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search products by name, category, or seller...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                  ),
                ),
              ),
              if (searchQuery.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.clear, size: 18, color: Colors.grey[400]),
                  onPressed: () => setState(() => searchQuery = ''),
                ),
            ],
          ),
        ),
        SizedBox(height: 16),

        // Filter and Sort Row
        Row(
          children: [
            // Filter Chips
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:
                      [
                            {'label': 'All', 'status': 'total'},
                            {'label': 'Active', 'status': 'active'},
                            {'label': 'Inactive', 'status': 'inactive'},
                          ]
                          .map(
                            (item) => Container(
                              margin: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(item['label']!),
                                selected:
                                    provider.currentStatus == item['status'],
                                onSelected: (selected) {
                                  if (selected) {
                                    provider.filterByStatus(item['status']!);
                                    setState(() => filter = item['label']!);
                                  }
                                },
                                selectedColor: Colors.blue,
                                labelStyle: TextStyle(
                                  color:
                                      provider.currentStatus == item['status']
                                      ? Colors.white
                                      : Colors.grey[700],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),
              ),
            ),

            // Sort Button
            PopupMenuButton<String>(
              onSelected: (value) => setState(() => _sortBy = value),
              itemBuilder: (context) => [
                PopupMenuItem(value: 'name', child: Text('Sort by Name')),
                PopupMenuItem(value: 'price', child: Text('Sort by Price')),
                PopupMenuItem(value: 'rating', child: Text('Sort by Rating')),
                PopupMenuItem(value: 'stock', child: Text('Sort by Stock')),
                PopupMenuItem(value: 'date', child: Text('Sort by Date')),
              ],
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.sort, color: Colors.grey[600], size: 20),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildListHeader(ProductManagementProvider provider) {
    return Row(
      children: [
        Text(
          'Products (${getFilteredProducts(provider).length})',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        Spacer(),
        Text(
          'Sort: ${_getSortLabel()}',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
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
              return _buildAdvancedProductCard(product, provider);
            },
          );
  }

  Widget _buildPagination(ProductManagementProvider provider) {
    final pagination = provider.pagination!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: provider.currentPage > 1
                ? () => provider.loadPreviousPage()
                : null,
          ),
          Text(
            'Page ${pagination.page} of ${pagination.pages}',
            style: const TextStyle(fontSize: 14),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: provider.currentPage < pagination.pages
                ? () => provider.loadNextPage()
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No products found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                searchQuery = '';
                filter = 'All';
              });
            },
            icon: Icon(Icons.refresh, size: 16),
            label: Text('Reset Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedProductCard(
    Product product,
    ProductManagementProvider provider,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showProductDetails(product, provider),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                // Product Header Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image with Featured Badge
                    Stack(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey[200],
                            image: product.images.isNotEmpty
                                ? DecorationImage(
                                    image: NetworkImage(product.images.first),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: product.images.isEmpty
                              ? Icon(
                                  Icons.image,
                                  size: 40,
                                  color: Colors.grey[400],
                                )
                              : null,
                        ),

                        // if (product.isFeatured)
                        //   Positioned(
                        //     top: 4,
                        //     left: 4,
                        //     child: Container(
                        //       padding: EdgeInsets.symmetric(
                        //         horizontal: 6,
                        //         vertical: 2,
                        //       ),
                        //       decoration: BoxDecoration(
                        //         color: Colors.purple,
                        //         borderRadius: BorderRadius.circular(8),
                        //       ),
                        //       child: Row(
                        //         mainAxisSize: MainAxisSize.min,
                        //         children: [
                        //           Icon(
                        //             Icons.star,
                        //             size: 10,
                        //             color: Colors.white,
                        //           ),
                        //           SizedBox(width: 2),
                        //           Text(
                        //             'Featured',
                        //             style: TextStyle(
                        //               color: Colors.white,
                        //               fontSize: 8,
                        //               fontWeight: FontWeight.bold,
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                      ],
                    ),
                    SizedBox(width: 12),

                    // Product Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  product.name,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[800],
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              _buildStatusIndicator(product),
                            ],
                          ),
                          SizedBox(height: 4),
                          Text(
                            product.category,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              _buildRatingStars(product.rating),
                              SizedBox(width: 4),
                              Text(
                                '${product.rating}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                ' (${product.reviewCount})',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              SizedBox(width: 16),
                              _buildStockIndicator(product.stock),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Description
                Text(
                  product.description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12),

                // Footer Actions
                Container(height: 1, color: Colors.grey[100]),
                SizedBox(height: 12),
                _buildActionButtons(product, provider),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(Product product) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    if (product.isBlocked) {
      statusColor = Colors.red;
      statusText = 'Blocked';
      statusIcon = Icons.block;
    } else if (!product.isApproved) {
      statusColor = Colors.orange;
      statusText = 'Pending';
      statusIcon = Icons.pending;
    } else if (product.isActive) {
      statusColor = Colors.green;
      statusText = 'Active';
      statusIcon = Icons.check_circle;
    } else {
      statusColor = Colors.grey;
      statusText = 'Inactive';
      statusIcon = Icons.pause_circle;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 12, color: statusColor),
          SizedBox(width: 4),
          Text(
            statusText,
            style: TextStyle(
              color: statusColor,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingStars(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating.floor() ? Icons.star : Icons.star_border,
          size: 14,
          color: Colors.amber,
        );
      }),
    );
  }

  Widget _buildStockIndicator(int stock) {
    Color color;
    String text;

    if (stock == 0) {
      color = Colors.red;
      text = 'Out of Stock';
    } else if (stock <= 10) {
      color = Colors.orange;
      text = 'Low Stock ($stock)';
    } else {
      color = Colors.green;
      text = 'In Stock ($stock)';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    Product product,
    ProductManagementProvider provider,
  ) {
    return Row(
      children: [
        // View Button
        _buildActionButton(
          Icons.visibility_outlined,
          'View',
          Colors.blue,
          () => _showProductDetails(product, provider),
        ),

        // Approve/Reject Buttons (for pending products)
        if (!product.isApproved && !product.isBlocked) ...[
          _buildActionButton(
            Icons.check_circle_outline,
            'Approve',
            Colors.green,
            () => _approveProduct(product, provider),
          ),
          _buildActionButton(
            Icons.cancel_outlined,
            'Reject',
            Colors.orange,
            () => _rejectProduct(product, provider),
          ),
        ],

        // Block/Unblock Button
        _buildActionButton(
          product.isBlocked ? Icons.lock_open_outlined : Icons.block_outlined,
          product.isBlocked ? 'Unblock' : 'Block',
          product.isBlocked ? Colors.green : Colors.red,
          () => _toggleBlockProduct(product, provider),
        ),

        // Edit Button
        _buildActionButton(
          Icons.edit_outlined,
          'Edit',
          Colors.blueGrey,
          () => _editProduct(product, provider),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    Color color,
    VoidCallback onPressed,
  ) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 14, color: color),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 6),
          minimumSize: Size.zero,
        ),
      ),
    );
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
        onStatusToggle: () => _toggleProductStatus(product, provider),
        onStockUpdate: (newStock) => _updateStock(product, newStock, provider),
      ),
    );
  }

  // Keep existing methods for compatibility
  void _toggleProductStatus(
    Product product,
    ProductManagementProvider provider,
  ) {
    _toggleBlockProduct(product, provider);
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
}

// Extended Product Model with new properties
extension ProductExtensions on Product {
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? sellerId,
    String? sellerName,
    List<String>? images,
    bool? isActive,
    bool? isApproved,
    bool? isFeatured,
    bool? isBlocked,
    int? stock,
    DateTime? createdAt,
    double? rating,
    int? reviewCount,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      images: images ?? this.images,
      isActive: isActive ?? this.isActive,
      isApproved: isApproved ?? this.isApproved,
      isFeatured: isFeatured ?? this.isFeatured,
      isBlocked: isBlocked ?? this.isBlocked,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}

// Product Edit Dialog
class ProductEditDialog extends StatefulWidget {
  final Product product;
  final Function(Product) onSave;

  const ProductEditDialog({
    Key? key,
    required this.product,
    required this.onSave,
  }) : super(key: key);

  @override
  _ProductEditDialogState createState() => _ProductEditDialogState();
}

class _ProductEditDialogState extends State<ProductEditDialog> {
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product.name);
    _priceController = TextEditingController(
      text: widget.product.price.toString(),
    );
    _stockController = TextEditingController(
      text: widget.product.stock.toString(),
    );
    _descriptionController = TextEditingController(
      text: widget.product.description,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Product'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Product Name'),
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _stockController,
              decoration: InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final updatedProduct = widget.product.copyWith(
              name: _nameController.text,
              price:
                  double.tryParse(_priceController.text) ??
                  widget.product.price,
              stock:
                  int.tryParse(_stockController.text) ?? widget.product.stock,
              description: _descriptionController.text,
            );
            widget.onSave(updatedProduct);
            Navigator.pop(context);
          },
          child: Text('Save'),
        ),
      ],
    );
  }
}
