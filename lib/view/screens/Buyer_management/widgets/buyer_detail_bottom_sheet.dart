import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_model.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_utils.dart';

class BuyerDetailBottomSheet extends StatelessWidget {
  final Buyer buyer;
  final VoidCallback onBlockToggle;

  const BuyerDetailBottomSheet({
    super.key,
    required this.buyer,
    required this.onBlockToggle,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = BuyerUtils.getStatusColor(buyer.isActive);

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
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundImage: buyer.avatar.isNotEmpty
                              ? NetworkImage(buyer.avatar)
                              : null,
                          radius: 40,
                          backgroundColor: Colors.blue[100],
                          child: buyer.avatar.isEmpty
                              ? Text(
                                  buyer.name[0].toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                )
                              : null,
                        ),
                        if (buyer.isBlocked)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.block,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      buyer.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      buyer.email,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // User Details
              _DetailItem(
                label: 'User Type',
                value: buyer.type,
                icon: Icons.person_outline,
              ),
              _DetailItem(
                label: 'Status',
                value: BuyerUtils.getStatusText(buyer.isActive),
                icon: buyer.isActive ? Icons.check_circle : Icons.block,
                valueColor: statusColor,
              ),
              _DetailItem(
                label: 'Phone',
                value: buyer.phone,
                icon: Icons.phone,
              ),
              if (buyer.businessName != null && buyer.businessName!.isNotEmpty)
                _DetailItem(
                  label: 'Business Name',
                  value: buyer.businessName!,
                  icon: Icons.business,
                ),
              _DetailItem(
                label: 'Address',
                value: buyer.formattedAddress,
                icon: Icons.location_on,
              ),
              _DetailItem(
                label: 'Join Date',
                value: BuyerUtils.formatDate(buyer.joinDate),
                icon: Icons.calendar_today,
              ),
              _DetailItem(
                label: 'User ID',
                value: buyer.id,
                icon: Icons.info_outline,
              ),
              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        onBlockToggle();
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        buyer.isBlocked ? Icons.lock_open : Icons.block,
                        size: 16,
                      ),
                      label: Text(
                        buyer.isBlocked ? 'UNBLOCK USER' : 'BLOCK USER',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: buyer.isBlocked
                            ? Colors.green
                            : Colors.red,
                        side: BorderSide(
                          color: buyer.isBlocked ? Colors.green : Colors.red,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.message, size: 16),
                      label: const Text('MESSAGE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('CLOSE'),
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
      margin: const EdgeInsets.only(bottom: 12),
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
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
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
