import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/seller_management/seller_model.dart';

class WarningDialog extends StatefulWidget {
  final Seller seller;
  final Function(String, String) onIssue;

  const WarningDialog({
    super.key,
    required this.seller,
    required this.onIssue,
  });

  @override
  State<WarningDialog> createState() => _WarningDialogState();
}

class _WarningDialogState extends State<WarningDialog> {
  final _reasonController = TextEditingController();
  String _selectedSeverity = 'medium';

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Issue Warning to ${widget.seller.businessName.isNotEmpty ? widget.seller.businessName : widget.seller.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: _selectedSeverity,
            items: ['low', 'medium', 'high']
                .map(
                  (severity) => DropdownMenuItem(
                    value: severity,
                    child: Text(severity.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _selectedSeverity = value!),
            decoration: const InputDecoration(labelText: 'Severity'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _reasonController,
            decoration: const InputDecoration(
              labelText: 'Reason for warning',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_reasonController.text.isNotEmpty) {
              widget.onIssue(_reasonController.text, _selectedSeverity);
              Navigator.pop(context);
            }
          },
          child: const Text('Issue Warning'),
        ),
      ],
    );
  }
}
