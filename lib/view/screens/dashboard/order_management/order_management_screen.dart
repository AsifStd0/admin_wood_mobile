import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/data/models/other_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_provider.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class OrderManagementScreen extends StatefulWidget {
  @override
  _OrderManagementScreenState createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  @override
  void initState() {
    super.initState();
    // Load orders on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderManagementProvider>().loadOrderStats();
    });
  }

  // Convert OrderModel list to Order list
  List<Order> getOrders(OrderManagementProvider provider) {
    return provider.orders.map((orderModel) => orderModel.toOrder()).toList();
  }

  List<Order> orders = [];

  String filter = 'All';
  String searchQuery = '';
  String _sortBy = 'date';

  List<Order> getFilteredOrders(OrderManagementProvider provider) {
    var filtered = getOrders(provider);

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

    // Apply status filter (map UI filter to API status)
    if (filter != 'All') {
      final apiStatus = _mapFilterToApiStatus(filter);
      if (apiStatus != null) {
        filtered = filtered
            .where((order) => order.status == filter.toLowerCase())
            .toList();
      }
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

  // Map UI filter to API status
  String? _mapFilterToApiStatus(String filter) {
    switch (filter.toLowerCase()) {
      case 'pending':
        return 'pending';
      case 'confirmed':
        return 'accepted';
      case 'shipped':
        return null; // Not in API
      case 'delivered':
        return 'completed';
      case 'cancelled':
        return 'cancelled';
      default:
        return null;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
      case 'accepted':
        return Colors.blue;
      case 'shipped':
        return Colors.purple;
      case 'delivered':
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Icons.pending_actions;
      case 'confirmed':
      case 'accepted':
        return Icons.thumb_up;
      case 'shipped':
        return Icons.local_shipping;
      case 'delivered':
      case 'completed':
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

  void _updateOrderStatus(
    Order order,
    String newStatus,
    OrderManagementProvider provider,
  ) async {
    // TODO: Implement API call to update order status
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Order ${order.id} status updated to $newStatus - API integration pending',
        ),
        backgroundColor: _getStatusColor(newStatus),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    provider.refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Order Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Consumer<OrderManagementProvider>(
          builder: (context, provider, child) {
            // Show loading on initial load
            if (provider.isLoading && provider.orders.isEmpty) {
              return _buildLoadingScreen();
            }

            // Show error if no data
            if (provider.errorMessage != null && provider.orders.isEmpty) {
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
                    // Statistics Grid
                    _buildStatisticsGrid(provider),
                    const SizedBox(height: 24),

                    // Search and Filters
                    _buildSearchAndFilters(provider),
                    const SizedBox(height: 20),

                    // Orders List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Orders List
                    _buildOrdersList(provider),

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
          Text('Loading orders...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(OrderManagementProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading orders',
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

  Widget _buildStatisticsGrid(OrderManagementProvider provider) {
    final counts = provider.counts;
    final totalOrders = counts?.total ?? 0;
    final pendingOrders = counts?.pending ?? 0;
    final completedOrders = counts?.completed ?? 0;

    final orderList = getOrders(provider);
    final totalRevenue = orderList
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
          'All orders',
        ),
        _buildAdvancedStatCard(
          'Pending',
          pendingOrders.toString(),
          Icons.pending_actions_outlined,
          Colors.orange,
          '${totalOrders > 0 ? (pendingOrders / totalOrders * 100).toStringAsFixed(0) : 0}% of total',
        ),
        _buildAdvancedStatCard(
          'Completed',
          completedOrders.toString(),
          Icons.check_circle_outline,
          Colors.green,
          '${totalOrders > 0 ? (completedOrders / totalOrders * 100).toStringAsFixed(0) : 0}% of total',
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

  Widget _buildSearchAndFilters(OrderManagementProvider provider) {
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
                            {'label': 'All', 'status': 'total'},
                            {'label': 'Pending', 'status': 'pending'},
                            {'label': 'Accepted', 'status': 'accepted'},
                            {'label': 'Completed', 'status': 'completed'},
                            {'label': 'Cancelled', 'status': 'cancelled'},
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

  Widget _buildListHeader(OrderManagementProvider provider) {
    return Row(
      children: [
        Text(
          'Orders (${getFilteredOrders(provider).length})',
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

  Widget _buildOrdersList(OrderManagementProvider provider) {
    final displayOrders = getFilteredOrders(provider);

    return displayOrders.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayOrders.length,
            itemBuilder: (context, index) {
              final order = displayOrders[index];
              return _buildAdvancedOrderCard(order, provider);
            },
          );
  }

  Widget _buildPagination(OrderManagementProvider provider) {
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

  Widget _buildAdvancedOrderCard(
    Order order,
    OrderManagementProvider provider,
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
          onTap: () => _showOrderDetails(order, provider),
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
                      () => _showOrderDetails(order, provider),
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
                        color: Colors.grey[200],
                        image: item.image.isNotEmpty
                            ? DecorationImage(
                                image: NetworkImage(item.image),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: item.image.isEmpty
                          ? Icon(Icons.image, size: 20, color: Colors.grey[400])
                          : null,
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

  void _showOrderDetails(Order order, OrderManagementProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OrderDetailBottomSheet(
        order: order,
        onStatusUpdate: (newStatus) =>
            _updateOrderStatus(order, newStatus, provider),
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
              color: Colors.grey[200],
              image: item.image.isNotEmpty
                  ? DecorationImage(
                      image: NetworkImage(item.image),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: item.image.isEmpty
                ? Icon(Icons.image, size: 20, color: Colors.grey[400])
                : null,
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
