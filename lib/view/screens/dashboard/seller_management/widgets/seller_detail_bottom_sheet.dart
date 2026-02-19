import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_model.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/widgets/seller_utils.dart';

class SellerDetailBottomSheet extends StatefulWidget {
  final Seller seller;
  final List<Warning> warnings;
  final Function(bool isActive, bool isVerified)? onStatusUpdate;
  final VoidCallback? onIssueWarning;

  const SellerDetailBottomSheet({
    super.key,
    required this.seller,
    required this.warnings,
    this.onStatusUpdate,
    this.onIssueWarning,
  });

  @override
  State<SellerDetailBottomSheet> createState() =>
      _SellerDetailBottomSheetState();
}

class _SellerDetailBottomSheetState extends State<SellerDetailBottomSheet> {
  late bool _isActive;
  late bool _isVerified;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _isActive = widget.seller.isActive;
    _isVerified = widget.seller.isVerified;
  }

  @override
  void didUpdateWidget(SellerDetailBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.seller.id != widget.seller.id) {
      _isActive = widget.seller.isActive;
      _isVerified = widget.seller.isVerified;
    }
  }

  Future<void> _handleActiveStatusChange(bool value) async {
    if (_isUpdating) {
      log('⏸️ Update already in progress, ignoring');
      return;
    }

    log('🔄 Active Status Change: $value (was: $_isActive)');
    setState(() {
      _isActive = value;
      _isUpdating = true;
    });

    if (widget.onStatusUpdate != null) {
      log(
        '📤 Calling onStatusUpdate with: isActive=$value, isVerified=$_isVerified',
      );
      try {
        widget.onStatusUpdate!(value, _isVerified);
        log('✅ onStatusUpdate called successfully');
        // Reset updating flag after a delay to allow API call to complete
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _isUpdating = false;
            });
          }
        });
      } catch (e) {
        log('❌ Error in onStatusUpdate: $e');
        // Revert on error
        if (mounted) {
          setState(() {
            _isActive = !value;
            _isUpdating = false;
          });
        }
      }
    } else {
      log('⚠️ onStatusUpdate is null!');
      if (mounted) {
        setState(() {
          _isActive = !value;
          _isUpdating = false;
        });
      }
    }
  }

  Future<void> _handleVerifiedStatusChange(bool value) async {
    if (_isUpdating) {
      log('⏸️ Update already in progress, ignoring');
      return;
    }

    log('🔄 Verified Status Change: $value (was: $_isVerified)');
    setState(() {
      _isVerified = value;
      _isUpdating = true;
    });

    if (widget.onStatusUpdate != null) {
      log(
        '📤 Calling onStatusUpdate with: isActive=$_isActive, isVerified=$value',
      );
      try {
        widget.onStatusUpdate!(_isActive, value);
        log('✅ onStatusUpdate called successfully');
        // Reset updating flag after a delay to allow API call to complete
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _isUpdating = false;
            });
          }
        });
      } catch (e) {
        log('❌ Error in onStatusUpdate: $e');
        // Revert on error
        if (mounted) {
          setState(() {
            _isVerified = !value;
            _isUpdating = false;
          });
        }
      }
    } else {
      log('⚠️ onStatusUpdate is null!');
      if (mounted) {
        setState(() {
          _isVerified = !value;
          _isUpdating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = SellerUtils.getStatusColor(widget.seller.status);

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
                    child: widget.seller.profileImage != null
                        ? ClipOval(
                            child: Image.network(
                              widget.seller.profileImage!,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Text(
                                    widget.seller.name[0].toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                            ),
                          )
                        : Text(
                            widget.seller.name[0].toUpperCase(),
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
                          widget.seller.businessName.isNotEmpty
                              ? widget.seller.businessName
                              : widget.seller.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.seller.name,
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
                      widget.seller.status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (widget.onIssueWarning != null)
                    OutlinedButton(
                      onPressed: () {
                        widget.onIssueWarning!();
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

              // Status Controls
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Admin Controls',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Active Status Toggle
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _isActive ? Icons.check_circle : Icons.cancel,
                              color: _isActive ? Colors.green : Colors.red,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Active Status',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: _isActive,
                          onChanged: _isUpdating
                              ? null
                              : (value) => _handleActiveStatusChange(value),
                          activeColor: Colors.green,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Verified Status Toggle
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _isVerified
                                  ? Icons.verified
                                  : Icons.verified_outlined,
                              color: _isVerified ? Colors.blue : Colors.grey,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Verified Status',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: _isVerified,
                          onChanged: _isUpdating
                              ? null
                              : (value) => _handleVerifiedStatusChange(value),
                          activeColor: Colors.blue,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Business Information
              const Text(
                'Business Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              _InfoItem(
                label: 'Email',
                value: widget.seller.email,
                icon: Icons.email,
              ),
              _InfoItem(
                label: 'Phone',
                value: widget.seller.phone,
                icon: Icons.phone,
              ),
              if (widget.seller.taxId.isNotEmpty)
                _InfoItem(
                  label: 'IBAN',
                  value: widget.seller.taxId,
                  icon: Icons.account_balance,
                ),
              if (widget.seller.businessAddress.isNotEmpty)
                _InfoItem(
                  label: 'Address',
                  value: widget.seller.businessAddress,
                  icon: Icons.location_on,
                ),
              if (widget.seller.businessDescription.isNotEmpty)
                _InfoItem(
                  label: 'Description',
                  value: widget.seller.businessDescription,
                  icon: Icons.description,
                ),
              _InfoItem(
                label: 'Registered',
                value: SellerUtils.formatDate(widget.seller.registrationDate),
                icon: Icons.calendar_today,
              ),
              const SizedBox(height: 20),

              // Documents Section
              if (widget.seller.documents.isNotEmpty) ...[
                Text(
                  'Documents (${widget.seller.documents.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...widget.seller.documents.map(
                  (doc) => _DocumentItem(docUrl: doc),
                ),
                const SizedBox(height: 20),
              ],

              // Warnings Section
              if (widget.warnings.isNotEmpty) ...[
                Text(
                  'Warnings (${widget.warnings.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...widget.warnings.map(
                  (warning) => _WarningItem(warning: warning),
                ),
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
        border: Border.all(color: warningColor.withOpacity(0.3)),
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
