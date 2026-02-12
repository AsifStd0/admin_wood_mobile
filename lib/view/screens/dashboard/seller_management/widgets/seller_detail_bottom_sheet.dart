import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_utils.dart';

class SellerDetailBottomSheet extends StatelessWidget {
  final Seller seller;
  final List<Warning> warnings;
  final Function(String)? onStatusUpdate;
  final VoidCallback? onIssueWarning;

  const SellerDetailBottomSheet({
    super.key,
    required this.seller,
    required this.warnings,
    this.onStatusUpdate,
    this.onIssueWarning,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = SellerUtils.getStatusColor(seller.status);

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
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blue[100],
                    child: seller.profileImage != null
                        ? ClipOval(
                            child: Image.network(
                              seller.profileImage!,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Text(
                                seller.name[0].toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        : Text(
                            seller.name[0].toUpperCase(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          seller.businessName.isNotEmpty
                              ? seller.businessName
                              : seller.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          seller.name,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Status
              Row(
                children: [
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
                      seller.status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (onIssueWarning != null)
                    OutlinedButton(
                      onPressed: () {
                        onIssueWarning!();
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                      ),
                      child: const Text('ISSUE WARNING'),
                    ),
                ],
              ),
              const SizedBox(height: 20),

              // Business Information
              const Text(
                'Business Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              _InfoItem(label: 'Email', value: seller.email, icon: Icons.email),
              _InfoItem(label: 'Phone', value: seller.phone, icon: Icons.phone),
              if (seller.taxId.isNotEmpty)
                _InfoItem(
                  label: 'IBAN',
                  value: seller.taxId,
                  icon: Icons.account_balance,
                ),
              if (seller.businessAddress.isNotEmpty)
                _InfoItem(
                  label: 'Address',
                  value: seller.businessAddress,
                  icon: Icons.location_on,
                ),
              if (seller.businessDescription.isNotEmpty)
                _InfoItem(
                  label: 'Description',
                  value: seller.businessDescription,
                  icon: Icons.description,
                ),
              _InfoItem(
                label: 'Registered',
                value: SellerUtils.formatDate(seller.registrationDate),
                icon: Icons.calendar_today,
              ),
              const SizedBox(height: 20),

              // Documents Section
              if (seller.documents.isNotEmpty) ...[
                Text(
                  'Documents (${seller.documents.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...seller.documents.map((doc) => _DocumentItem(docUrl: doc)),
                const SizedBox(height: 20),
              ],

              // Warnings Section
              if (warnings.isNotEmpty) ...[
                Text(
                  'Warnings (${warnings.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...warnings.map((warning) => _WarningItem(warning: warning)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _InfoItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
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
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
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

class _DocumentItem extends StatelessWidget {
  final String docUrl;

  const _DocumentItem({required this.docUrl});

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
          const Icon(Icons.description, color: Colors.blue),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              docUrl.split('/').last,
              style: const TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.visibility, size: 18),
            onPressed: () {
              // Implement document viewing
            },
          ),
          IconButton(
            icon: const Icon(Icons.download, size: 18),
            onPressed: () {
              // Implement document download
            },
          ),
        ],
      ),
    );
  }
}

class _WarningItem extends StatelessWidget {
  final Warning warning;

  const _WarningItem({required this.warning});

  @override
  Widget build(BuildContext context) {
    final warningColor = SellerUtils.getWarningColor(warning.severity);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warningColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: warningColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: warningColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  warning.severity.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                SellerUtils.formatDate(warning.date),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(warning.reason, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            'Issued by: ${warning.issuedBy}',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
