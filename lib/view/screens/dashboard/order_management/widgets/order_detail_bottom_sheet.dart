import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wood_service_admin/data/models/other_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/order_management/widgets/order_utils.dart';

class OrderDetailBottomSheet extends StatelessWidget {
  final Order order;
  final Function(String) onStatusUpdate;

  const OrderDetailBottomSheet({
    super.key,
    required this.order,
    required this.onStatusUpdate,
  });

  Future<void> _downloadInvoice(BuildContext context, Order order) async {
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
                        'Invoice copied to clipboard and shared!\nFile: $fileName',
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

  @override
  Widget build(BuildContext context) {
    final statusColor = OrderUtils.getStatusColor(order.status);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
      ),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Order Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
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
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      order.status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Order Information Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 2.2,
                children: [
                  _DetailItem(
                    label: 'Order Date',
                    value: OrderUtils.formatDate(order.orderDate),
                    icon: Icons.calendar_today,
                  ),
                  _DetailItem(
                    label: 'Total Amount',
                    value: '\$${order.totalAmount.toStringAsFixed(2)}',
                    icon: Icons.attach_money,
                  ),
                  _DetailItem(
                    label: 'Payment Status',
                    value: order.paymentStatus,
                    icon: Icons.payment,
                    valueColor: OrderUtils.getPaymentStatusColor(
                      order.paymentStatus,
                    ),
                  ),
                  if (order.deliveryDate != null)
                    _DetailItem(
                      label: 'Delivery Date',
                      value: OrderUtils.formatDate(order.deliveryDate!),
                      icon: Icons.local_shipping,
                    ),
                ],
              ),
              const SizedBox(height: 20),

              // Buyer and Seller Information
              _PartyInfo(
                role: 'Buyer',
                name: order.buyerName,
                icon: Icons.person,
              ),
              const SizedBox(height: 12),
              _PartyInfo(
                role: 'Seller',
                name: order.sellerName,
                icon: Icons.store,
              ),
              const SizedBox(height: 20),

              // Shipping Address
              const Text(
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
              const SizedBox(height: 20),

              // Order Items
              Text(
                'Order Items (${order.items.length})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              ...order.items.map((item) => _OrderItem(item: item)),
              const SizedBox(height: 24),

              // Action Buttons
              Column(
                children: [
                  // Invoice Download Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _downloadInvoice(context, order),
                      icon: const Icon(Icons.download, size: 20),
                      label: const Text('Download Invoice'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('CLOSE'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _DetailItem({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 2),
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
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: valueColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PartyInfo extends StatelessWidget {
  final String role;
  final String name;
  final IconData icon;

  const _PartyInfo({
    required this.role,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 12),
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
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final OrderItem item;

  const _OrderItem({required this.item});

  @override
  Widget build(BuildContext context) {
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
                ? const Icon(Icons.image, size: 20, color: Colors.grey)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Quantity: ${item.quantity} × \$${item.price.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            '\$${(item.quantity * item.price).toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
