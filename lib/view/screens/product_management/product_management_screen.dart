import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/view/screens/product_management/product_management_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class ProductManagementScreen extends StatefulWidget {
  @override
  _ProductManagementScreenState createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  List<Product> products = [
    Product(
      id: '1',
      name: 'Teak Wood Planks',
      description:
          'Premium grade A teak wood planks, perfect for furniture making and outdoor projects. Resistant to water and insects.',
      price: 120.0,
      category: 'Wood',
      sellerId: '2',
      sellerName: 'Sarah Johnson',
      images: [
        'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
      ],
      isActive: true,
      isApproved: true,
      isFeatured: true,
      isBlocked: false,
      stock: 50,
      createdAt: DateTime(2024, 1, 15),
      rating: 4.8,
      reviewCount: 23,
    ),
    Product(
      id: '2',
      name: 'Oak Wood Sheets',
      description:
          'High-quality oak wood sheets for construction and interior design projects. Durable and beautiful grain.',
      price: 85.0,
      category: 'Wood',
      sellerId: '4',
      sellerName: 'Emma Davis',
      images: [
        'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
      ],
      isActive: true,
      isApproved: false, // Pending approval
      isFeatured: false,
      isBlocked: false,
      stock: 30,
      createdAt: DateTime(2024, 2, 10),
      rating: 4.6,
      reviewCount: 15,
    ),
    Product(
      id: '3',
      name: 'Pine Wood Beams',
      description:
          'Strong pine wood beams for structural support and construction. Lightweight yet sturdy.',
      price: 65.0,
      category: 'Wood',
      sellerId: '6',
      sellerName: 'Lisa Anderson',
      images: [
        'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
      ],
      isActive: false,
      isApproved: true,
      isFeatured: false,
      isBlocked: true, // Blocked product
      stock: 0,
      createdAt: DateTime(2024, 1, 25),
      rating: 4.4,
      reviewCount: 8,
    ),
    Product(
      id: '4',
      name: 'Mahogany Blocks',
      description:
          'Luxurious mahogany wood blocks for high-end furniture and decorative items.',
      price: 150.0,
      category: 'Wood',
      sellerId: '8',
      sellerName: 'Jennifer Taylor',
      images: [
        'https://images.unsplash.com/photo-1596541223130-5d0c0b0b5c1a?w=400',
      ],
      isActive: true,
      isApproved: true,
      isFeatured: true,
      isBlocked: false,
      stock: 20,
      createdAt: DateTime(2024, 3, 1),
      rating: 4.9,
      reviewCount: 12,
    ),
    Product(
      id: '5',
      name: 'Cedar Panels',
      description:
          'Aromatic cedar panels perfect for closet lining and outdoor furniture. Natural insect repellent.',
      price: 95.0,
      category: 'Wood',
      sellerId: '10',
      sellerName: 'Amanda White',
      images: [
        'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400',
      ],
      isActive: true,
      isApproved: false, // Pending approval
      isFeatured: false,
      isBlocked: false,
      stock: 15,
      createdAt: DateTime(2024, 2, 28),
      rating: 4.7,
      reviewCount: 18,
    ),
  ];

  String filter = 'All';
  String searchQuery = '';
  bool _isLoading = false;
  String _sortBy = 'name';

  List<Product> get filteredProducts {
    var filtered = products;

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
    } else if (filter == 'Featured') {
      filtered = filtered.where((product) => product.isFeatured).toList();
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
  void _approveProduct(Product product) async {
    setState(() => _isLoading = true);
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return p.copyWith(isApproved: true, isActive: true);
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} approved successfully'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _rejectProduct(Product product) async {
    setState(() => _isLoading = true);
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return p.copyWith(isApproved: false, isActive: false);
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} rejected'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Block/Unblock Product
  void _toggleBlockProduct(Product product) async {
    setState(() => _isLoading = true);
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return p.copyWith(isBlocked: !p.isBlocked, isActive: p.isBlocked);
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} ${product.isBlocked ? 'unblocked' : 'blocked'}',
        ),
        backgroundColor: product.isBlocked ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Feature/Unfeature Product
  void _toggleFeatureProduct(Product product) async {
    setState(() => _isLoading = true);
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return p.copyWith(isFeatured: !p.isFeatured);
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} ${product.isFeatured ? 'unfeatured' : 'featured'}',
        ),
        backgroundColor: product.isFeatured ? Colors.grey : Colors.purple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Edit Product
  void _editProduct(Product product) {
    showDialog(
      context: context,
      builder: (context) => ProductEditDialog(
        product: product,
        onSave: (updatedProduct) => _updateProduct(updatedProduct),
      ),
    );
  }

  void _updateProduct(Product updatedProduct) {
    setState(() {
      products = products.map((p) {
        if (p.id == updatedProduct.id) {
          return updatedProduct;
        }
        return p;
      }).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${updatedProduct.name} updated successfully'),
        backgroundColor: Colors.blue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Product Management', showBackButton: false),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: _isLoading
            ? _buildLoadingScreen()
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Cards Grid
                    _buildStatisticsGrid(),
                    const SizedBox(height: 24),

                    // Search and Filters Row
                    _buildSearchAndFilters(),
                    const SizedBox(height: 20),

                    // Products List Header
                    _buildListHeader(),
                    const SizedBox(height: 16),

                    // Products List
                    _buildProductsList(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          SizedBox(height: 16),
          Text(
            'Updating product...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsGrid() {
    final totalProducts = products.length;
    final activeProducts = products
        .where((p) => p.isActive && !p.isBlocked)
        .length;
    final pendingProducts = products
        .where((p) => !p.isApproved && !p.isBlocked)
        .length;
    final blockedProducts = products.where((p) => p.isBlocked).length;
    final featuredProducts = products.where((p) => p.isFeatured).length;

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
          'All products',
        ),
        _buildAdvancedStatCard(
          'Active',
          activeProducts.toString(),
          Icons.check_circle_outline,
          Colors.green,
          'Approved & active',
        ),
        _buildAdvancedStatCard(
          'Pending',
          pendingProducts.toString(),
          Icons.pending_outlined,
          Colors.orange,
          'Awaiting approval',
        ),
        // _buildAdvancedStatCard(
        //   'Featured',
        //   featuredProducts.toString(),
        //   Icons.star_outline,
        //   Colors.purple,
        //   'Featured products',
        // ),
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

  Widget _buildSearchAndFilters() {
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
                            'All',
                            'Active',
                            'Pending',
                            // 'Featured',
                            'Blocked',
                            'Out of Stock',
                            'Low Stock',
                          ]
                          .map(
                            (type) => Container(
                              margin: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(type),
                                selected: filter == type,
                                onSelected: (selected) =>
                                    setState(() => filter = type),
                                selectedColor: Colors.blue,
                                labelStyle: TextStyle(
                                  color: filter == type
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

  Widget _buildListHeader() {
    return Row(
      children: [
        Text(
          'Products (${filteredProducts.length})',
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

  Widget _buildProductsList() {
    final displayProducts = filteredProducts;

    return displayProducts.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayProducts.length,
            itemBuilder: (context, index) {
              final product = displayProducts[index];
              return _buildAdvancedProductCard(product);
            },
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

  Widget _buildAdvancedProductCard(Product product) {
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
          onTap: () => _showProductDetails(product),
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
                            image: DecorationImage(
                              image: NetworkImage(product.images.first),
                              fit: BoxFit.cover,
                            ),
                          ),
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
                _buildActionButtons(product),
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

  Widget _buildActionButtons(Product product) {
    return Row(
      children: [
        // View Button
        _buildActionButton(
          Icons.visibility_outlined,
          'View',
          Colors.blue,
          () => _showProductDetails(product),
        ),

        // Approve/Reject Buttons (for pending products)
        if (!product.isApproved && !product.isBlocked) ...[
          _buildActionButton(
            Icons.check_circle_outline,
            'Approve',
            Colors.green,
            () => _approveProduct(product),
          ),
          _buildActionButton(
            Icons.cancel_outlined,
            'Reject',
            Colors.orange,
            () => _rejectProduct(product),
          ),
        ],

        // Block/Unblock Button
        _buildActionButton(
          product.isBlocked ? Icons.lock_open_outlined : Icons.block_outlined,
          product.isBlocked ? 'Unblock' : 'Block',
          product.isBlocked ? Colors.green : Colors.red,
          () => _toggleBlockProduct(product),
        ),

        // // Feature/Unfeature Button
        // _buildActionButton(
        //   product.isFeatured ? Icons.star_outline : Icons.star_border_outlined,
        //   product.isFeatured ? 'Unfeature' : 'Feature',
        //   product.isFeatured ? Colors.grey : Colors.purple,
        //   () => _toggleFeatureProduct(product),
        // ),

        // Edit Button
        _buildActionButton(
          Icons.edit_outlined,
          'Edit',
          Colors.blueGrey,
          () => _editProduct(product),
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

  void _showProductDetails(Product product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductDetailBottomSheet(
        product: product,
        onStatusToggle: () => _toggleProductStatus(product),
        onStockUpdate: (newStock) => _updateStock(product, newStock),
      ),
    );
  }

  // Keep existing methods for compatibility
  void _toggleProductStatus(Product product) {
    _toggleBlockProduct(product);
  }

  void _updateStock(Product product, int newStock) {
    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return p.copyWith(stock: newStock);
        }
        return p;
      }).toList();
    });
  }

  void _showStockDialog(Product product) {
    showDialog(
      context: context,
      builder: (context) => StockUpdateDialog(
        product: product,
        onUpdate: (newStock) => _updateStock(product, newStock),
      ),
    );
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
