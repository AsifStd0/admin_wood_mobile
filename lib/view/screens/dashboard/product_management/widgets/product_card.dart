import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/product_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/widgets/product_utils.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final ProductManagementProvider provider;
  final VoidCallback onTap;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onToggleBlock;
  final VoidCallback onEdit;

  const ProductCard({
    super.key,
    required this.product,
    required this.provider,
    required this.onTap,
    required this.onApprove,
    required this.onReject,
    required this.onToggleBlock,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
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
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                // Product Header Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image
                    _buildProductImage(),
                    const SizedBox(width: 12),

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
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              _buildStatusIndicator(),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product.category,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _buildRatingRow(),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(width: 16),
                              _buildStockIndicator(),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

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
                const SizedBox(height: 12),

                // Footer Actions
                Container(height: 1, color: Colors.grey[100]),
                const SizedBox(height: 12),
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Stack(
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
      ],
    );
  }

  Widget _buildStatusIndicator() {
    final statusColor = ProductUtils.getStatusColor(product);
    final statusIcon = ProductUtils.getStatusIcon(product);
    final statusText = ProductUtils.getStatusText(product);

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
          const SizedBox(width: 4),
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

  Widget _buildRatingRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          return Icon(
            index < product.rating.floor()
                ? Icons.star
                : Icons.star_border,
            size: 14,
            color: Colors.amber,
          );
        }),
        const SizedBox(width: 4),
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
    );
  }

  Widget _buildStockIndicator() {
    final stockColor = ProductUtils.getStockColor(product.stock);
    final stockText = ProductUtils.getStockText(product.stock);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: stockColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        stockText,
        style: TextStyle(
          color: stockColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        _buildActionButton(
          Icons.visibility_outlined,
          'View',
          Colors.blue,
          onTap,
        ),
        if (!product.isApproved && !product.isBlocked) ...[
          _buildActionButton(
            Icons.check_circle_outline,
            'Approve',
            Colors.green,
            onApprove,
          ),
          _buildActionButton(
            Icons.cancel_outlined,
            'Reject',
            Colors.orange,
            onReject,
          ),
        ],
        _buildActionButton(
          product.isBlocked
              ? Icons.lock_open_outlined
              : Icons.block_outlined,
          product.isBlocked ? 'Unblock' : 'Block',
          product.isBlocked ? Colors.green : Colors.red,
          onToggleBlock,
        ),
        _buildActionButton(
          Icons.edit_outlined,
          'Edit',
          Colors.blueGrey,
          onEdit,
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
}
