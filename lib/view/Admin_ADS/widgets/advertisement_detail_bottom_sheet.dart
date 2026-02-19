import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_model.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_provider.dart';
import 'package:wood_service_admin/view/Admin_ADS/widgets/advertisement_utils.dart';

class AdvertisementDetailBottomSheet extends StatefulWidget {
  final Advertisement advertisement;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final Future<bool> Function(String id, int position)? onApprove;
  final Future<bool> Function(String id, String reason)? onReject;
  final Future<bool> Function(String id)? onDeleteCallback;

  const AdvertisementDetailBottomSheet({
    super.key,
    required this.advertisement,
    this.onEdit,
    this.onDelete,
    this.onApprove,
    this.onReject,
    this.onDeleteCallback,
  });

  @override
  State<AdvertisementDetailBottomSheet> createState() =>
      _AdvertisementDetailBottomSheetState();
}

class _AdvertisementDetailBottomSheetState
    extends State<AdvertisementDetailBottomSheet> {
  final TextEditingController _rejectionReasonController =
      TextEditingController();
  final TextEditingController _positionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _positionController.text = widget.advertisement.position.toString();
  }

  @override
  void dispose() {
    _rejectionReasonController.dispose();
    _positionController.dispose();
    super.dispose();
  }

  void _approveAdvertisement() async {
    final position = int.tryParse(_positionController.text) ?? 1;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Approve Advertisement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Are you sure you want to approve this advertisement?'),
            const SizedBox(height: 16),
            TextField(
              controller: _positionController,
              decoration: const InputDecoration(
                labelText: 'Position',
                border: OutlineInputBorder(),
                hintText: 'Enter position (1, 2, 3...)',
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Approve'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      bool success = false;

      // Use callback if provided, otherwise use provider
      if (widget.onApprove != null) {
        success = await widget.onApprove!(widget.advertisement.id, position);
      } else {
        final provider = context.read<AdvertisementProvider>();
        success = await provider.approveAdvertisement(
          id: widget.advertisement.id,
          position: position,
        );
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Advertisement approved successfully'
                  : 'Failed to approve advertisement',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
          ),
        );
      }
    }
  }

  void _rejectAdvertisement() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Advertisement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Please provide a reason for rejection:'),
            const SizedBox(height: 16),
            TextField(
              controller: _rejectionReasonController,
              decoration: const InputDecoration(
                labelText: 'Rejection Reason',
                border: OutlineInputBorder(),
                hintText: 'Enter reason for rejection',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_rejectionReasonController.text.isNotEmpty) {
                Navigator.pop(context, true);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      bool success = false;

      // Use callback if provided, otherwise use provider
      if (widget.onReject != null) {
        success = await widget.onReject!(
          widget.advertisement.id,
          _rejectionReasonController.text,
        );
      } else {
        final provider = context.read<AdvertisementProvider>();
        success = await provider.rejectAdvertisement(
          id: widget.advertisement.id,
          reason: _rejectionReasonController.text,
        );
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Advertisement rejected successfully'
                  : 'Failed to reject advertisement',
            ),
            backgroundColor: success ? Colors.orange : Colors.red,
          ),
        );
      }
    }
  }

  void _deleteAdvertisement() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Advertisement'),
        content: Text(
          'Are you sure you want to delete this advertisement? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      bool success = false;

      // Use callback if provided, otherwise use provider
      if (widget.onDeleteCallback != null) {
        success = await widget.onDeleteCallback!(widget.advertisement.id);
      } else if (widget.onDelete != null) {
        widget.onDelete!();
        success = true;
      } else {
        final provider = context.read<AdvertisementProvider>();
        success = await provider.deleteAdvertisement(widget.advertisement.id);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Advertisement deleted successfully'
                  : 'Failed to delete advertisement',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = AdvertisementUtils.getStatusColor(
      widget.advertisement.status,
    );
    final statusIcon = AdvertisementUtils.getStatusIcon(
      widget.advertisement.status,
    );
    final activeColor = AdvertisementUtils.getActiveColor(
      widget.advertisement.isActive,
    );
    final isCurrentlyActive = AdvertisementUtils.isCurrentlyActive(
      widget.advertisement.startDate,
      widget.advertisement.endDate,
      widget.advertisement.isActive,
    );

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Advertisement Details',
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
              const SizedBox(height: 16),

              // Service Image
              if (widget.advertisement.serviceImages.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.advertisement.serviceImages.first,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.image,
                          size: 50,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 16),

              // Service Title
              Text(
                widget.advertisement.serviceTitle,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Status and Active Badges
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 16, color: statusColor),
                        const SizedBox(width: 6),
                        Text(
                          AdvertisementUtils.getStatusText(
                            widget.advertisement.status,
                          ),
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: activeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isCurrentlyActive ? Icons.check_circle : Icons.cancel,
                          size: 16,
                          color: activeColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isCurrentlyActive ? 'Active Now' : 'Not Active',
                          style: TextStyle(
                            color: activeColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Details Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
                children: [
                  _buildDetailItem(
                    'Position',
                    widget.advertisement.position.toString(),
                    Icons.numbers,
                    Colors.blue,
                  ),
                  _buildDetailItem(
                    'Price',
                    '\$${widget.advertisement.servicePrice.toStringAsFixed(2)}',
                    Icons.attach_money,
                    Colors.green,
                  ),
                  _buildDetailItem(
                    'Category',
                    widget.advertisement.serviceCategory ?? 'N/A',
                    Icons.category,
                    Colors.orange,
                  ),
                  _buildDetailItem(
                    'Created',
                    AdvertisementUtils.getRelativeTime(
                      widget.advertisement.createdAt,
                    ),
                    Icons.calendar_today,
                    Colors.purple,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Date Range
              Text(
                'Date Range',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.play_arrow, size: 16, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          'Start: ${AdvertisementUtils.formatDateTime(widget.advertisement.startDate)}',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.stop, size: 16, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(
                          'End: ${AdvertisementUtils.formatDateTime(widget.advertisement.endDate)}',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Created By
              if (widget.advertisement.createdByName != null)
                Text(
                  'Created By',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              if (widget.advertisement.createdByName != null)
                const SizedBox(height: 8),
              if (widget.advertisement.createdByName != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 20, color: Colors.blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.advertisement.createdByName!,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (widget.advertisement.createdByEmail != null)
                              Text(
                                widget.advertisement.createdByEmail!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),

              // Rejection Reason
              if (widget.advertisement.rejectionReason != null &&
                  widget.advertisement.rejectionReason!.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.warning, color: Colors.red[700]),
                          const SizedBox(width: 8),
                          Text(
                            'Rejection Reason',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.red[700],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.advertisement.rejectionReason!,
                        style: TextStyle(fontSize: 14, color: Colors.red[800]),
                      ),
                    ],
                  ),
                ),
              if (widget.advertisement.rejectionReason != null &&
                  widget.advertisement.rejectionReason!.isNotEmpty)
                const SizedBox(height: 20),

              // Action Buttons
              Column(
                children: [
                  // Approve/Reject buttons for pending status
                  if (widget.advertisement.status == 'pending')
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _approveAdvertisement,
                            icon: const Icon(Icons.check_circle, size: 20),
                            label: const Text('Approve'),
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
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _rejectAdvertisement,
                            icon: const Icon(Icons.cancel, size: 20),
                            label: const Text('Reject'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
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
                  if (widget.advertisement.status == 'pending')
                    const SizedBox(height: 12),
                  // Edit/Delete buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: widget.onEdit ?? () {},
                          icon: const Icon(Icons.edit, size: 20),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: Colors.blue.shade300),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _deleteAdvertisement,
                          icon: const Icon(Icons.delete, size: 20),
                          label: const Text('Delete'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: Colors.red.shade300),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
