import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wood_service_admin/data/models/other_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/order_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_card.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_search_filters.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_statistics_grid.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_utils.dart';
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

  Future<void> _generateInvoice(Order order) async {
    try {
      // Generate invoice content
      final invoiceContent = _generateInvoiceContent(order);

      // Show loading dialog
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) =>
              const Center(child: CircularProgressIndicator()),
        );
      }

      // Copy to clipboard first (always works)
      await Clipboard.setData(ClipboardData(text: invoiceContent));

      // Try to save and share file
      try {
        // Save invoice to file
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            'Invoice_${order.id}_${DateTime.now().millisecondsSinceEpoch}.txt';
        final file = File('${directory.path}/$fileName');

        await file.writeAsString(invoiceContent);

        if (context.mounted) {
          Navigator.pop(context); // Close loading dialog

          // Try to share the file
          try {
            final xFile = XFile(file.path);
            await Share.shareXFiles(
              [xFile],
              text: 'Invoice for Order ${order.id}',
              subject: 'Invoice - ${order.id}',
            );
          } catch (shareError) {
            // If share fails, fall back to text sharing
            await Share.share(invoiceContent, subject: 'Invoice - ${order.id}');
          }

          // Show success message
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Invoice saved and ready to share!\nFile: $fileName',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 4),
                behavior: SnackBarBehavior.floating,
                action: SnackBarAction(
                  label: 'View',
                  textColor: Colors.white,
                  onPressed: () {
                    _showInvoicePreview(context, invoiceContent, fileName);
                  },
                ),
              ),
            );
          }
        }
      } catch (fileError) {
        // If file operations fail, just use clipboard and text share
        if (context.mounted) {
          Navigator.pop(context); // Close loading dialog

          // Share as text instead
          try {
            await Share.share(invoiceContent, subject: 'Invoice - ${order.id}');
          } catch (shareError) {
            // If share also fails, just show clipboard message
          }

          // Show success message
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Invoice copied to clipboard! You can paste it anywhere.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 4),
                behavior: SnackBarBehavior.floating,
                action: SnackBarAction(
                  label: 'View',
                  textColor: Colors.white,
                  onPressed: () {
                    _showInvoicePreview(
                      context,
                      invoiceContent,
                      'Invoice_${order.id}',
                    );
                  },
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      if (context.mounted) {
        // Close loading dialog if open
        try {
          Navigator.pop(context);
        } catch (_) {}

        // Show error with helpful message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Error: ${e.toString().length > 100 ? e.toString().substring(0, 100) + "..." : e.toString()}\nInvoice copied to clipboard as backup.',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'View',
              textColor: Colors.white,
              onPressed: () {
                final invoiceContent = _generateInvoiceContent(order);
                _showInvoicePreview(
                  context,
                  invoiceContent,
                  'Invoice_${order.id}',
                );
              },
            ),
          ),
        );
      }
    }
  }

  String _generateInvoiceContent(Order order) {
    final buffer = StringBuffer();

    buffer.writeln('═══════════════════════════════════════');
    buffer.writeln('           INVOICE');
    buffer.writeln('═══════════════════════════════════════');
    buffer.writeln('');
    buffer.writeln('Invoice Number: ${order.id}');
    buffer.writeln('Order Date: ${OrderUtils.formatDate(order.orderDate)}');
    buffer.writeln('');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('BUYER INFORMATION');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('Name: ${order.buyerName}');
    buffer.writeln('Shipping Address: ${order.shippingAddress}');
    buffer.writeln('');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('SELLER INFORMATION');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('Name: ${order.sellerName}');
    buffer.writeln('');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('ORDER ITEMS');
    buffer.writeln('───────────────────────────────────────');

    double subtotal = 0;
    for (var item in order.items) {
      final itemTotal = item.quantity * item.price;
      subtotal += itemTotal;
      buffer.writeln('${item.productName}');
      buffer.writeln(
        '  Quantity: ${item.quantity} × \$${item.price.toStringAsFixed(2)} = \$${itemTotal.toStringAsFixed(2)}',
      );
      buffer.writeln('');
    }

    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('PAYMENT SUMMARY');
    buffer.writeln('───────────────────────────────────────');
    buffer.writeln('Subtotal: \$${subtotal.toStringAsFixed(2)}');
    buffer.writeln('Total Amount: \$${order.totalAmount.toStringAsFixed(2)}');
    buffer.writeln('Payment Status: ${order.paymentStatus.toUpperCase()}');
    buffer.writeln('Order Status: ${order.status.toUpperCase()}');
    if (order.deliveryDate != null) {
      buffer.writeln(
        'Delivery Date: ${OrderUtils.formatDate(order.deliveryDate!)}',
      );
    }
    buffer.writeln('');
    buffer.writeln('═══════════════════════════════════════');
    buffer.writeln('Thank you for your business!');
    buffer.writeln('═══════════════════════════════════════');

    return buffer.toString();
  }

  void _showInvoicePreview(
    BuildContext context,
    String invoiceContent,
    String fileName,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.receipt, color: Colors.green, size: 28),
            const SizedBox(width: 8),
            Expanded(child: Text('Invoice: $fileName')),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Invoice has been saved and copied to clipboard.',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                Container(
                  constraints: const BoxConstraints(maxHeight: 300),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      invoiceContent,
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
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
