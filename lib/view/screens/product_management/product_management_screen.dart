import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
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
          'Premium grade A teak wood planks, perfect for furniture making',
      price: 120.0,
      category: 'Wood',
      sellerId: '2',
      sellerName: 'Sarah Johnson',
      images: [
        'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
      ],
      isActive: true,
      stock: 50,
      createdAt: DateTime(2024, 1, 15),
      rating: 4.8,
      reviewCount: 23,
    ),
    Product(
      id: '2',
      name: 'Oak Wood Sheets',
      description: 'High-quality oak wood sheets for construction',
      price: 85.0,
      category: 'Wood',
      sellerId: '4',
      sellerName: 'Emma Davis',
      images: [
        'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
      ],
      isActive: true,
      stock: 30,
      createdAt: DateTime(2024, 2, 10),
      rating: 4.6,
      reviewCount: 15,
    ),
    Product(
      id: '3',
      name: 'Pine Wood Beams',
      description: 'Strong pine wood beams for structural support',
      price: 65.0,
      category: 'Wood',
      sellerId: '6',
      sellerName: 'Lisa Anderson',
      images: [
        'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
      ],
      isActive: false,
      stock: 0,
      createdAt: DateTime(2024, 1, 25),
      rating: 4.4,
      reviewCount: 8,
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  // Mobile responsive helper methods
  double _getMobileSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 400) return size;
    return size * 0.85;
  }

  double _getMobileFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 400) return size;
    return size * 0.9;
  }

  List<Product> get filteredProducts {
    var filtered = products;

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
                ),
          )
          .toList();
    }

    if (filter == 'Active') {
      filtered = filtered.where((product) => product.isActive).toList();
    } else if (filter == 'Inactive') {
      filtered = filtered.where((product) => !product.isActive).toList();
    } else if (filter == 'Out of Stock') {
      filtered = filtered.where((product) => product.stock == 0).toList();
    }

    return filtered;
  }

  void _toggleProductStatus(Product product) {
    setState(() {
      products = products.map((p) {
        if (p.id == product.id) {
          return Product(
            id: p.id,
            name: p.name,
            description: p.description,
            price: p.price,
            category: p.category,
            sellerId: p.sellerId,
            sellerName: p.sellerName,
            images: p.images,
            isActive: !p.isActive,
            stock: p.stock,
            createdAt: p.createdAt,
            rating: p.rating,
            reviewCount: p.reviewCount,
          );
        }
        return p;
      }).toList();
    });
  }

  void _showProductDetails(Product product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildProductDetailSheet(product),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Products'),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(_getMobileSize(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Statistics Cards - Horizontal Scroll for mobile
              _buildStatisticsCards(context),
              SizedBox(height: _getMobileSize(context, 16)),

              // Search Bar
              _buildSearchBar(context),
              SizedBox(height: _getMobileSize(context, 12)),

              // Filter Chips
              _buildFilterChips(context),
              SizedBox(height: _getMobileSize(context, 16)),

              // Products List
              Expanded(child: _buildProductsList(context)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildStatisticsCards(BuildContext context) {
    final totalProducts = products.length;
    final activeProducts = products.where((p) => p.isActive).length;
    final outOfStock = products.where((p) => p.stock == 0).length;

    return SizedBox(
      height: _getMobileSize(context, 110),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(width: _getMobileSize(context, 4)),
          _buildStatCard(
            context,
            'Total',
            totalProducts.toString(),
            Icons.inventory_2,
            Colors.blue,
          ),
          SizedBox(width: _getMobileSize(context, 8)),
          _buildStatCard(
            context,
            'Active',
            activeProducts.toString(),
            Icons.check_circle,
            Colors.green,
          ),
          SizedBox(width: _getMobileSize(context, 8)),
          _buildStatCard(
            context,
            'Out of Stock',
            outOfStock.toString(),
            Icons.error,
            Colors.orange,
          ),
          SizedBox(width: _getMobileSize(context, 4)),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: _getMobileSize(context, 120),
      padding: EdgeInsets.all(_getMobileSize(context, 12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getMobileSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(_getMobileSize(context, 6)),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: _getMobileFontSize(context, 16),
            ),
          ),
          SizedBox(height: _getMobileSize(context, 4)),
          Text(
            value,
            style: TextStyle(
              fontSize: _getMobileFontSize(context, 16),
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: _getMobileFontSize(context, 10),
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: _getMobileSize(context, 50),
      padding: EdgeInsets.symmetric(horizontal: _getMobileSize(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getMobileSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Colors.grey,
            size: _getMobileFontSize(context, 20),
          ),
          SizedBox(width: _getMobileSize(context, 12)),
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search products...',
                hintStyle: TextStyle(fontSize: _getMobileFontSize(context, 14)),
                border: InputBorder.none,
              ),
              style: TextStyle(fontSize: _getMobileFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return SizedBox(
      height: _getMobileSize(context, 40),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(width: _getMobileSize(context, 4)),
          ...['All', 'Active', 'Inactive', 'Out of Stock'].map(
            (type) => Padding(
              padding: EdgeInsets.only(right: _getMobileSize(context, 8)),
              child: FilterChip(
                label: Text(
                  type,
                  style: TextStyle(fontSize: _getMobileFontSize(context, 12)),
                ),
                selected: filter == type,
                onSelected: (selected) => setState(() => filter = type),
              ),
            ),
          ),
          SizedBox(width: _getMobileSize(context, 4)),
        ],
      ),
    );
  }

  Widget _buildProductsList(BuildContext context) {
    final displayProducts = filteredProducts;

    if (displayProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: _getMobileFontSize(context, 60),
              color: Colors.grey[300],
            ),
            SizedBox(height: _getMobileSize(context, 16)),
            Text(
              'No products found',
              style: TextStyle(
                fontSize: _getMobileFontSize(context, 16),
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: displayProducts.length,
      itemBuilder: (context, index) {
        final product = displayProducts[index];
        return _buildProductCard(context, product);
      },
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return Card(
      margin: EdgeInsets.only(bottom: _getMobileSize(context, 12)),
      child: Padding(
        padding: EdgeInsets.all(_getMobileSize(context, 12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Product Image
                Container(
                  width: _getMobileSize(context, 60),
                  height: _getMobileSize(context, 60),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      _getMobileSize(context, 8),
                    ),
                    color: Colors.grey[200],
                    image: DecorationImage(
                      image: NetworkImage(product.images.first),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: _getMobileSize(context, 12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: TextStyle(
                          fontSize: _getMobileFontSize(context, 16),
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: _getMobileSize(context, 4)),
                      Text(
                        product.category,
                        style: TextStyle(
                          fontSize: _getMobileFontSize(context, 12),
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: _getMobileSize(context, 4)),
                      Row(
                        children: [
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: _getMobileFontSize(context, 14),
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          SizedBox(width: _getMobileSize(context, 8)),
                          Text(
                            'Stock: ${product.stock}',
                            style: TextStyle(
                              fontSize: _getMobileFontSize(context, 12),
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: _getMobileSize(context, 8)),
            Text(
              product.description.length > 80
                  ? '${product.description.substring(0, 80)}...'
                  : product.description,
              style: TextStyle(
                fontSize: _getMobileFontSize(context, 12),
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: _getMobileSize(context, 12)),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: _getMobileSize(context, 8),
                    vertical: _getMobileSize(context, 4),
                  ),
                  decoration: BoxDecoration(
                    color: product.isActive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      _getMobileSize(context, 4),
                    ),
                  ),
                  child: Text(
                    product.isActive ? 'Active' : 'Inactive',
                    style: TextStyle(
                      color: product.isActive ? Colors.green : Colors.red,
                      fontSize: _getMobileFontSize(context, 10),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Spacer(),
                IconButton(
                  icon: Icon(
                    Icons.visibility,
                    size: _getMobileFontSize(context, 18),
                  ),
                  onPressed: () => _showProductDetails(product),
                  color: Colors.blue,
                ),
                IconButton(
                  icon: Icon(
                    product.isActive ? Icons.pause : Icons.play_arrow,
                    size: _getMobileFontSize(context, 18),
                  ),
                  onPressed: () => _toggleProductStatus(product),
                  color: product.isActive ? Colors.orange : Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductDetailSheet(Product product) {
    return Container(
      padding: EdgeInsets.all(_getMobileSize(context, 20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(_getMobileSize(context, 16)),
          topRight: Radius.circular(_getMobileSize(context, 16)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: _getMobileSize(context, 40),
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: _getMobileSize(context, 20)),
          Text(
            product.name,
            style: TextStyle(
              fontSize: _getMobileFontSize(context, 20),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: _getMobileSize(context, 16)),
          Container(
            width: double.infinity,
            height: _getMobileSize(context, 200),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_getMobileSize(context, 12)),
              image: DecorationImage(
                image: NetworkImage(product.images.first),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: _getMobileSize(context, 16)),
          _buildDetailRow('Category', product.category),
          _buildDetailRow('Price', '\$${product.price.toStringAsFixed(2)}'),
          _buildDetailRow('Stock', product.stock.toString()),
          _buildDetailRow('Seller', product.sellerName),
          _buildDetailRow(
            'Rating',
            '${product.rating} (${product.reviewCount} reviews)',
          ),
          _buildDetailRow('Status', product.isActive ? 'Active' : 'Inactive'),
          SizedBox(height: _getMobileSize(context, 20)),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Close'),
                ),
              ),
              SizedBox(width: _getMobileSize(context, 12)),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _toggleProductStatus(product),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: product.isActive
                        ? Colors.orange
                        : Colors.green,
                  ),
                  child: Text(product.isActive ? 'Deactivate' : 'Activate'),
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: _getMobileSize(context, 8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _getMobileSize(context, 80),
            child: Text(
              '$label:',
              style: TextStyle(
                fontSize: _getMobileFontSize(context, 14),
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: _getMobileFontSize(context, 14),
                color: Colors.grey[900],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
