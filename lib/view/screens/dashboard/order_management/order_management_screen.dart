import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/data/models/other_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_search_filters.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_statistics_grid.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class OrderManagementScreen extends StatefulWidget {
  const OrderManagementScreen({super.key});

  @override
  State<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  String _searchQuery = '';
  String _sortBy = 'date';

  @override
  void initState() {
    super.initState();
    // Load orders on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderManagementProvider>().loadOrders();
    });
  }

  // Convert OrderModel list to Order list
  List<Order> getOrders(OrderManagementProvider provider) {
    return provider.orders.map((orderModel) => orderModel.toOrder()).toList();
  }

  List<Order> getFilteredOrders(OrderManagementProvider provider) {
    var filtered = getOrders(provider);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((order) {
        return order.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            order.buyerName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            order.sellerName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            order.items.any(
              (item) => item.productName.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ),
            );
      }).toList();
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
        backgroundColor: Colors.blue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    provider.refresh();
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
    // TODO: Implement invoice generation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice for ${order.id}'),
        content: const Text('Invoice generation functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Download'),
          ),
        ],
      ),
    );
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
                    OrderStatisticsGrid(provider: provider),
                    const SizedBox(height: 24),

                    // Search and Filters
                    OrderSearchFilters(
                      provider: provider,
                      onSearchChanged: (query) {
                        setState(() => _searchQuery = query);
                      },
                      onSortChanged: (sort) {
                        setState(() => _sortBy = sort);
                      },
                      currentSort: _sortBy,
                    ),
                    const SizedBox(height: 20),

                    // Orders List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Orders List
                    _buildOrdersList(provider),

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

  Widget _buildListHeader(OrderManagementProvider provider) {
    return Row(
      children: [
        Text(
          'Orders (${getFilteredOrders(provider).length})',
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
              return OrderCard(
                order: order,
                onTap: () => _showOrderDetails(order, provider),
                onInvoice: () => _generateInvoice(order),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No orders found',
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
