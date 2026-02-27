import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_model.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/widgets/buyer_utils.dart';

class BuyerDetailBottomSheet extends StatefulWidget {
  final Buyer buyer;
  final Function(bool isActive, bool isVerified)? onStatusUpdate;

  const BuyerDetailBottomSheet({
    super.key,
    required this.buyer,
    this.onStatusUpdate,
  });

  @override
  State<BuyerDetailBottomSheet> createState() => _BuyerDetailBottomSheetState();
}

class _BuyerDetailBottomSheetState extends State<BuyerDetailBottomSheet> {
  late bool _isActive;
  late bool _isVerified;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _isActive = widget.buyer.isActive;
    _isVerified = widget.buyer.isVerified;
  }

  @override
  void didUpdateWidget(BuyerDetailBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.buyer.id != widget.buyer.id) {
      _isActive = widget.buyer.isActive;
      _isVerified = widget.buyer.isVerified;
    }
  }

  Future<void> _handleActiveStatusChange(bool value) async {
    if (_isUpdating) {
      log('⏸️ Update already in progress, ignoring');
      return;
    }

    log('🔄 Buyer Active Status Change: $value (was: $_isActive)');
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

    log('🔄 Buyer Verified Status Change: $value (was: $_isVerified)');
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
    final statusColor = BuyerUtils.getStatusColor(_isActive);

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
                          backgroundImage: widget.buyer.avatar.isNotEmpty
                              ? NetworkImage(widget.buyer.avatar)
                              : null,
                          radius: 40,
                          backgroundColor: Colors.blue[100],
                          child: widget.buyer.avatar.isEmpty
                              ? Text(
                                  widget.buyer.name[0].toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                )
                              : null,
                        ),
                        if (widget.buyer.isBlocked)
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
                      widget.buyer.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.buyer.email,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Admin Controls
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
                    Row(
                      children: [
                        Icon(
                          Icons.admin_panel_settings,
                          color: Colors.blue,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Admin Controls',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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

              // User Details
              const Text(
                'User Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              _DetailItem(
                label: 'User Type',
                value: widget.buyer.type,
                icon: Icons.person_outline,
              ),
              _DetailItem(
                label: 'Status',
                value: BuyerUtils.getStatusText(_isActive),
                icon: _isActive ? Icons.check_circle : Icons.block,
                valueColor: statusColor,
              ),
              _DetailItem(
                label: 'Phone',
                value: widget.buyer.phone,
                icon: Icons.phone,
              ),
              if (widget.buyer.businessName != null &&
                  widget.buyer.businessName!.isNotEmpty)
                _DetailItem(
                  label: 'Business Name',
                  value: widget.buyer.businessName!,
                  icon: Icons.business,
                ),
              _DetailItem(
                label: 'Address',
                value: widget.buyer.formattedAddress,
                icon: Icons.location_on,
              ),
              _DetailItem(
                label: 'Join Date',
                value: BuyerUtils.formatDate(widget.buyer.joinDate),
                icon: Icons.calendar_today,
              ),
              _DetailItem(
                label: 'User ID',
                value: widget.buyer.id,
                icon: Icons.info_outline,
              ),
              // const SizedBox(height: 24),

              // // Action Buttons
              // Row(
              //   children: [
              //     Expanded(
              //       child: ElevatedButton.icon(
              //         onPressed: () => Navigator.pop(context),
              //         icon: const Icon(Icons.message, size: 16),
              //         label: const Text('MESSAGE'),
              //         style: ElevatedButton.styleFrom(
              //           backgroundColor: Colors.blue,
              //           foregroundColor: Colors.white,
              //           padding: const EdgeInsets.symmetric(vertical: 12),
              //           shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(10),
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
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
