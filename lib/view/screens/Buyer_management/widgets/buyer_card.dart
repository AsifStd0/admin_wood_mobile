import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_model.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_utils.dart';

class BuyerCard extends StatelessWidget {
  final Buyer buyer;
  final VoidCallback onTap;
  final VoidCallback onBlockToggle;
  final VoidCallback onEdit;

  const BuyerCard({
    super.key,
    required this.buyer,
    required this.onTap,
    required this.onBlockToggle,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = BuyerUtils.getStatusColor(buyer.isActive);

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
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // User Info Row
                Row(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundImage: buyer.avatar.isNotEmpty
                              ? NetworkImage(buyer.avatar)
                              : null,
                          radius: 24,
                          backgroundColor: Colors.blue[100],
                          child: buyer.avatar.isEmpty
                              ? Text(
                                  buyer.name[0].toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                        if (buyer.isBlocked)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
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
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            buyer.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            buyer.email,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _StatusChip(
                                text: buyer.type,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 6),
                              _StatusChip(
                                text: BuyerUtils.getStatusText(buyer.isActive),
                                color: statusColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          BuyerUtils.formatDate(buyer.joinDate),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Action Buttons
                Container(height: 1, color: Colors.grey[100]),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _ActionButton(
                      icon: Icons.visibility_outlined,
                      label: 'View',
                      color: Colors.blue,
                      onPressed: onTap,
                    ),
                    _ActionButton(
                      icon: buyer.isBlocked
                          ? Icons.lock_open_outlined
                          : Icons.block_outlined,
                      label: buyer.isBlocked ? 'Unblock' : 'Block',
                      color: buyer.isBlocked ? Colors.green : Colors.red,
                      onPressed: onBlockToggle,
                    ),
                    _ActionButton(
                      icon: Icons.edit_outlined,
                      label: 'Edit',
                      color: Colors.orange,
                      onPressed: onEdit,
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
}

class _StatusChip extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusChip({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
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
