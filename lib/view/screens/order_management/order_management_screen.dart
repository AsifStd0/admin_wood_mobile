import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class OrderManagementScreen extends StatefulWidget {
  @override
  _OrderManagementScreenState createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  List<Order> orders = [
    Order(
      id: 'ORD-001',
      buyerId: '1',
      buyerName: 'John Smith',
      sellerId: '2',
      sellerName: 'Sarah Johnson',
      items: [
        OrderItem(
          productId: '1',
          productName: 'Teak Wood Planks',
          quantity: 10,
          price: 120.0,
          image:
              'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
        ),
      ],
      totalAmount: 1200.0,
      status: 'delivered',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 10),
      deliveryDate: DateTime(2024, 3, 15),
      shippingAddress: '123 Main St, New York, NY',
    ),
    Order(
      id: 'ORD-002',
      buyerId: '3',
      buyerName: 'Mike Wilson',
      sellerId: '4',
      sellerName: 'Emma Davis',
      items: [
        OrderItem(
          productId: '2',
          productName: 'Oak Wood Sheets',
          quantity: 5,
          price: 85.0,
          image:
              'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
        ),
      ],
      totalAmount: 425.0,
      status: 'shipped',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 12),
      deliveryDate: null,
      shippingAddress: '456 Oak Ave, Los Angeles, CA',
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  List<Order> get filteredOrders {
    var filtered = orders;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (order) =>
                order.id.toLowerCase().contains(searchQuery.toLowerCase()) ||
                order.buyerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                order.sellerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    if (filter != 'All') {
      filtered = filtered
          .where((order) => order.status == filter.toLowerCase())
          .toList();
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'shipped':
        return Colors.purple;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Helper method for responsive sizing
  double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 400) return size;
    return size * 0.9;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Order Management'),

      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Statistics Cards
              _buildStatisticsCards(context),
              SizedBox(height: _getResponsiveSize(context, 20)),

              // Search and Filters
              _buildSearchFilterSection(context),
              SizedBox(height: _getResponsiveSize(context, 20)),

              // Orders List
              Expanded(child: _buildOrdersList(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatisticsCards(BuildContext context) {
    final totalOrders = orders.length;
    final pendingOrders = orders.where((o) => o.status == 'pending').length;
    final deliveredOrders = orders.where((o) => o.status == 'delivered').length;
    final totalRevenue = orders
        .where((o) => o.paymentStatus == 'paid')
        .fold(0.0, (sum, order) => sum + order.totalAmount);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard(
            context,
            'Total Orders',
            totalOrders.toString(),
            Icons.shopping_cart,
            Colors.blue,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildStatCard(
            context,
            'Pending',
            pendingOrders.toString(),
            Icons.pending,
            Colors.orange,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildStatCard(
            context,
            'Delivered',
            deliveredOrders.toString(),
            Icons.check_circle,
            Colors.green,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildStatCard(
            context,
            'Revenue',
            '\$${totalRevenue.toStringAsFixed(0)}',
            Icons.attach_money,
            Colors.purple,
          ),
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
      width: _getResponsiveSize(context, 120),
      padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(_getResponsiveSize(context, 8)),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          SizedBox(height: _getResponsiveSize(context, 12)),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          SizedBox(height: _getResponsiveSize(context, 4)),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchFilterSection(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Container(
          height: _getResponsiveSize(context, 45),
          padding: EdgeInsets.symmetric(
            horizontal: _getResponsiveSize(context, 16),
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              _getResponsiveSize(context, 12),
            ),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey, size: 20),
              SizedBox(width: _getResponsiveSize(context, 12)),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search orders...',
                    hintStyle: TextStyle(fontSize: 14),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: _getResponsiveSize(context, 12)),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Pending', 'Confirmed', 'Shipped', 'Delivered']
                .map(
                  (type) => Container(
                    margin: EdgeInsets.only(
                      right: _getResponsiveSize(context, 8),
                    ),
                    child: FilterChip(
                      label: Text(type, style: TextStyle(fontSize: 12)),
                      selected: filter == type,
                      onSelected: (selected) => setState(() => filter = type),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersList(BuildContext context) {
    final displayOrders = filteredOrders;

    return displayOrders.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 50,
                  color: Colors.grey[300],
                ),
                SizedBox(height: _getResponsiveSize(context, 16)),
                Text(
                  'No orders found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          )
        : ListView.builder(
            itemCount: displayOrders.length,
            itemBuilder: (context, index) {
              final order = displayOrders[index];
              return _buildOrderCard(context, order);
            },
          );
  }

  Widget _buildOrderCard(BuildContext context, Order order) {
    return Container(
      margin: EdgeInsets.only(bottom: _getResponsiveSize(context, 12)),
      padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Text(
                order.id,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: _getResponsiveSize(context, 12),
                  vertical: _getResponsiveSize(context, 6),
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(order.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(
                    _getResponsiveSize(context, 8),
                  ),
                ),
                child: Text(
                  order.status.toUpperCase(),
                  style: TextStyle(
                    color: _getStatusColor(order.status),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: _getResponsiveSize(context, 12)),

          // Order Details
          _buildOrderDetailRow('Buyer', order.buyerName),
          SizedBox(height: _getResponsiveSize(context, 8)),
          _buildOrderDetailRow(
            'Amount',
            '\$${order.totalAmount.toStringAsFixed(2)}',
          ),
          SizedBox(height: _getResponsiveSize(context, 8)),
          _buildOrderDetailRow(
            'Date',
            '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}',
          ),
          SizedBox(height: _getResponsiveSize(context, 8)),

          // Products
          Text(
            'Products:',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: _getResponsiveSize(context, 4)),
          ...order.items.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: _getResponsiveSize(context, 4)),
              child: Text(
                '• ${item.productName} (x${item.quantity})',
                style: TextStyle(fontSize: 12, color: Colors.grey[700]),
              ),
            ),
          ),
          SizedBox(height: _getResponsiveSize(context, 12)),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.visibility, size: 16),
                  label: Text('View', style: TextStyle(fontSize: 12)),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: _getResponsiveSize(context, 8),
                    ),
                  ),
                ),
              ),
              SizedBox(width: _getResponsiveSize(context, 8)),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.edit, size: 16),
                  label: Text('Edit', style: TextStyle(fontSize: 12)),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: _getResponsiveSize(context, 8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailRow(String label, String value) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
        Text(value, style: TextStyle(fontSize: 12, color: Colors.grey[800])),
      ],
    );
  }
}
