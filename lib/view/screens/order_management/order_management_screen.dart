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
        OrderItem(
          productId: '2',
          productName: 'Oak Wood Sheets',
          quantity: 5,
          price: 85.0,
          image:
              'https://images.unsplash.com/photo-1560448204-603b3fc33ddc?w=400',
        ),
      ],
      totalAmount: 1200.0,
      status: 'delivered',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 10),
      deliveryDate: DateTime(2024, 3, 15),
      shippingAddress: '123 Main St, New York, NY 10001',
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
      shippingAddress: '456 Oak Ave, Los Angeles, CA 90210',
    ),
    Order(
      id: 'ORD-003',
      buyerId: '5',
      buyerName: 'Robert Brown',
      sellerId: '6',
      sellerName: 'Lisa Anderson',
      items: [
        OrderItem(
          productId: '3',
          productName: 'Pine Wood Beams',
          quantity: 8,
          price: 65.0,
          image:
              'https://images.unsplash.com/photo-1572981779307-38f8b0456222?w=400',
        ),
      ],
      totalAmount: 520.0,
      status: 'confirmed',
      paymentStatus: 'paid',
      orderDate: DateTime(2024, 3, 14),
      deliveryDate: null,
      shippingAddress: '789 Pine Rd, Chicago, IL 60601',
    ),
    Order(
      id: 'ORD-004',
      buyerId: '7',
      buyerName: 'David Miller',
      sellerId: '8',
      sellerName: 'Jennifer Taylor',
      items: [
        OrderItem(
          productId: '4',
          productName: 'Mahogany Blocks',
          quantity: 3,
          price: 150.0,
          image:
              'https://images.unsplash.com/photo-1596541223130-5d0c0b0b5c1a?w=400',
        ),
      ],
      totalAmount: 450.0,
      status: 'pending',
      paymentStatus: 'pending',
      orderDate: DateTime(2024, 3, 15),
      deliveryDate: null,
      shippingAddress: '321 Cedar Ln, Houston, TX 77001',
    ),
    Order(
      id: 'ORD-005',
      buyerId: '9',
      buyerName: 'Christopher Lee',
      sellerId: '10',
      sellerName: 'Amanda White',
      items: [
        OrderItem(
          productId: '5',
          productName: 'Cedar Panels',
          quantity: 12,
          price: 95.0,
          image:
              'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400',
        ),
      ],
      totalAmount: 1140.0,
      status: 'cancelled',
      paymentStatus: 'refunded',
      orderDate: DateTime(2024, 3, 8),
      deliveryDate: null,
      shippingAddress: '654 Maple St, Phoenix, AZ 85001',
    ),
  ];

  String filter = 'All';
  String searchQuery = '';
  bool _isLoading = false;
  String _sortBy = 'date';

  List<Order> get filteredOrders {
    var filtered = orders;

    // Apply search filter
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
                ) ||
                order.items.any(
                  (item) => item.productName.toLowerCase().contains(
                    searchQuery.toLowerCase(),
                  ),
                ),
          )
          .toList();
    }

    // Apply status filter
    if (filter != 'All') {
      filtered = filtered
          .where((order) => order.status == filter.toLowerCase())
          .toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'amount':
          return b.totalAmount.compareTo(a.totalAmount);
        case 'buyer':
          return a.buyerName.compareTo(b.buyerName);
        default:
          return b.orderDate.compareTo(a.orderDate);
      }
    });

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

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.pending_actions;
      case 'confirmed':
        return Icons.thumb_up;
      case 'shipped':
        return Icons.local_shipping;
      case 'delivered':
        return Icons.check_circle;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.shopping_cart;
    }
  }

  Color _getPaymentStatusColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'refunded':
        return Colors.red;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _updateOrderStatus(Order order, String newStatus) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      orders = orders.map((o) {
        if (o.id == order.id) {
          return Order(
            id: o.id,
            buyerId: o.buyerId,
            buyerName: o.buyerName,
            sellerId: o.sellerId,
            sellerName: o.sellerName,
            items: o.items,
            totalAmount: o.totalAmount,
            status: newStatus,
            paymentStatus: o.paymentStatus,
            orderDate: o.orderDate,
            deliveryDate: newStatus == 'delivered'
                ? DateTime.now()
                : o.deliveryDate,
            shippingAddress: o.shippingAddress,
          );
        }
        return o;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} status updated to ${newStatus}'),
        backgroundColor: _getStatusColor(newStatus),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Order Management', showBackButton: false),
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
                    // Statistics Grid
                    _buildStatisticsGrid(),
                    const SizedBox(height: 24),

                    // Search and Filters
                    _buildSearchAndFilters(),
                    const SizedBox(height: 20),

                    // Orders List Header
                    _buildListHeader(),
                    const SizedBox(height: 16),

                    // Orders List
                    _buildOrdersList(),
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
            'Updating order...',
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
    final totalOrders = orders.length;
    final pendingOrders = orders.where((o) => o.status == 'pending').length;
    final deliveredOrders = orders.where((o) => o.status == 'delivered').length;
    final totalRevenue = orders
        .where((o) => o.paymentStatus == 'paid')
        .fold(0.0, (sum, order) => sum + order.totalAmount);
    final avgOrderValue = totalOrders > 0 ? totalRevenue / totalOrders : 0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildAdvancedStatCard(
          'Total Orders',
          totalOrders.toString(),
          Icons.shopping_cart_outlined,
          Colors.blue,
          '+12% from last month',
        ),
        _buildAdvancedStatCard(
          'Pending',
          pendingOrders.toString(),
          Icons.pending_actions_outlined,
          Colors.orange,
          '${(pendingOrders / totalOrders * 100).toStringAsFixed(0)}% of total',
        ),
        _buildAdvancedStatCard(
          'Delivered',
          deliveredOrders.toString(),
          Icons.check_circle_outline,
          Colors.green,
          '${(deliveredOrders / totalOrders * 100).toStringAsFixed(0)}% of total',
        ),
        _buildAdvancedStatCard(
          'Revenue',
          '\$${totalRevenue.toStringAsFixed(0)}',
          Icons.attach_money_outlined,
          Colors.purple,
          'Avg: \$${avgOrderValue.toStringAsFixed(0)} per order',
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
      padding: const EdgeInsets.all(16),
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
              SizedBox(width: 10),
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
                    hintText:
                        'Search orders by ID, buyer, seller, or product...',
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
                            'Pending',
                            'Confirmed',
                            'Shipped',
                            'Delivered',
                            'Cancelled',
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
                PopupMenuItem(value: 'date', child: Text('Sort by Date')),
                PopupMenuItem(value: 'amount', child: Text('Sort by Amount')),
                PopupMenuItem(value: 'buyer', child: Text('Sort by Buyer')),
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
          'Orders (${filteredOrders.length})',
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
      case 'amount':
        return 'Amount';
      case 'buyer':
        return 'Buyer';
      default:
        return 'Date';
    }
  }

  Widget _buildOrdersList() {
    final displayOrders = filteredOrders;

    return displayOrders.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayOrders.length,
            itemBuilder: (context, index) {
              final order = displayOrders[index];
              return _buildAdvancedOrderCard(order);
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No orders found',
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

  Widget _buildAdvancedOrderCard(Order order) {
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
          onTap: () => _showOrderDetails(order),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header Row
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.id,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            _formatDate(order.orderDate),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(
                              order.status,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getStatusIcon(order.status),
                                size: 12,
                                color: _getStatusColor(order.status),
                              ),
                              SizedBox(width: 4),
                              Text(
                                order.status.toUpperCase(),
                                style: TextStyle(
                                  color: _getStatusColor(order.status),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getPaymentStatusColor(
                              order.paymentStatus,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            order.paymentStatus.toUpperCase(),
                            style: TextStyle(
                              color: _getPaymentStatusColor(
                                order.paymentStatus,
                              ),
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Buyer and Seller Info
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Buyer',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            order.buyerName,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Seller',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            order.sellerName,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '\$${order.totalAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Products Preview
                _buildProductsPreview(order.items),
                SizedBox(height: 12),

                // Action Buttons
                Container(height: 1, color: Colors.grey[100]),
                SizedBox(height: 12),
                Row(
                  children: [
                    _buildActionButton(
                      Icons.visibility_outlined,
                      'View',
                      Colors.blue,
                      () => _showOrderDetails(order),
                    ),
                    // _buildActionButton(
                    //   Icons.local_shipping_outlined,
                    //   'Track',
                    //   Colors.purple,
                    //   () => _trackOrder(order),
                    // ),
                    // _buildActionButton(
                    //   Icons.edit_outlined,
                    //   'Update',
                    //   Colors.orange,
                    //   () => _showStatusUpdateDialog(order),
                    // ),
                    _buildActionButton(
                      Icons.receipt_outlined,
                      'Invoice',
                      Colors.green,
                      () => _generateInvoice(order),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductsPreview(List<OrderItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Products (${items.length})',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: 8),
        ...items
            .take(2)
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        image: DecorationImage(
                          image: NetworkImage(item.image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.productName,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Qty: ${item.quantity} × \$${item.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        if (items.length > 2)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              '+ ${items.length - 2} more items',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[500],
                fontStyle: FontStyle.italic,
              ),
            ),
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

  void _showOrderDetails(Order order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OrderDetailBottomSheet(
        order: order,
        onStatusUpdate: (newStatus) => _updateOrderStatus(order, newStatus),
      ),
    );
  }

  void _showStatusUpdateDialog(Order order) {
    showDialog(
      context: context,
      builder: (context) => StatusUpdateDialog(
        order: order,
        onUpdate: (newStatus) => _updateOrderStatus(order, newStatus),
      ),
    );
  }

  void _trackOrder(Order order) {
    // Implement order tracking
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Track Order ${order.id}'),
        content: Text('Order tracking functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _generateInvoice(Order order) {
    // Implement invoice generation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice for ${order.id}'),
        content: Text('Invoice generation functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Download'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Enhanced Bottom Sheet for Order Details
class OrderDetailBottomSheet extends StatelessWidget {
  final Order order;
  final Function(String) onStatusUpdate;

  const OrderDetailBottomSheet({
    Key? key,
    required this.order,
    required this.onStatusUpdate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Order Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),

              // Order ID and Status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.id,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(order.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      order.status.toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(order.status),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // Order Information Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 2.2,
                children: [
                  _buildDetailItem(
                    'Order Date',
                    _formatDate(order.orderDate),
                    Icons.calendar_today,
                  ),
                  _buildDetailItem(
                    'Total Amount',
                    '\$${order.totalAmount.toStringAsFixed(2)}',
                    Icons.attach_money,
                  ),
                  _buildDetailItem(
                    'Payment Status',
                    order.paymentStatus,
                    Icons.payment,
                  ),
                  if (order.deliveryDate != null)
                    _buildDetailItem(
                      'Delivery Date',
                      _formatDate(order.deliveryDate!),
                      Icons.local_shipping,
                    ),
                ],
              ),
              SizedBox(height: 20),

              // Buyer and Seller Information
              _buildPartyInfo('Buyer', order.buyerName, Icons.person),
              SizedBox(height: 12),
              _buildPartyInfo('Seller', order.sellerName, Icons.store),
              SizedBox(height: 20),

              // Shipping Address
              Text(
                'Shipping Address',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.shippingAddress,
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ),
              SizedBox(height: 10),

              // Order Items
              Text(
                'Order Items (${order.items.length})',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              ...order.items.map((item) => _buildOrderItem(item)),
              SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showStatusUpdateDialog(context),
                      icon: Icon(Icons.edit, size: 16),
                      label: Text('UPDATE STATUS'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.blue,
                        side: BorderSide(color: Colors.blue),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  SizedBox(width: 6),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _generateInvoice(context),
                      icon: Icon(Icons.receipt, size: 16),
                      label: Text('INVOICE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('CLOSE'),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  value,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartyInfo(String role, String name, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  name,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(OrderItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(item.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 2),
                Text(
                  'Quantity: ${item.quantity} × \$${item.price.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            '\$${(item.quantity * item.price).toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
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

  void _showStatusUpdateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) =>
          StatusUpdateDialog(order: order, onUpdate: onStatusUpdate),
    );
  }

  void _generateInvoice(BuildContext context) {
    // Implement invoice generation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice for ${order.id}'),
        content: Text('Invoice would be generated here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Status Update Dialog
class StatusUpdateDialog extends StatefulWidget {
  final Order order;
  final Function(String) onUpdate;

  const StatusUpdateDialog({
    Key? key,
    required this.order,
    required this.onUpdate,
  }) : super(key: key);

  @override
  _StatusUpdateDialogState createState() => _StatusUpdateDialogState();
}

class _StatusUpdateDialogState extends State<StatusUpdateDialog> {
  String? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.order.status;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Update Order Status'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Current status: ${widget.order.status}'),
          SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedStatus,
            items: ['pending', 'confirmed', 'shipped', 'delivered', 'cancelled']
                .map(
                  (status) => DropdownMenuItem(
                    value: status,
                    child: Text(status.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _selectedStatus = value),
            decoration: InputDecoration(
              labelText: 'New Status',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_selectedStatus != null) {
              widget.onUpdate(_selectedStatus!);
              Navigator.pop(context);
              Navigator.pop(context); // Close the bottom sheet too
            }
          },
          child: Text('Update'),
        ),
      ],
    );
  }
}
