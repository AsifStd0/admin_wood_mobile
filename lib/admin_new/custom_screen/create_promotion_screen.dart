// create_promotion_screen.dart
import 'package:flutter/material.dart';

class CreatePromotionScreen extends StatefulWidget {
  const CreatePromotionScreen({super.key});

  @override
  State<CreatePromotionScreen> createState() => _CreatePromotionScreenState();
}

class _CreatePromotionScreenState extends State<CreatePromotionScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _durationController = TextEditingController(
    text: '7',
  );
  final TextEditingController _budgetController = TextEditingController(
    text: '500',
  );
  final TextEditingController _couponCodeController = TextEditingController();

  String _promotionType = 'Discount';
  double _discountValue = 10;
  String _selectedSeller = 'All Sellers';
  DateTime? _startDate;
  DateTime? _endDate;
  String _status = 'Draft';

  final List<String> _promotionTypes = [
    'Discount',
    'Featured',
    'Top Seller',
    'Sponsored',
    'Free Shipping',
    'Buy One Get One',
    'Bundle Deal',
    'Limited Time Offer',
  ];

  final List<String> _sellers = [
    'All Sellers',
    'Furniture Master Co.',
    'Woodcraft Studio',
    'Modern Home Decor',
    'Outdoor Living',
    'Kitchen Specialists',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Promotion'),
        backgroundColor: Colors.orange[50],
        foregroundColor: Colors.orange[800],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: _previewPromotion,
            tooltip: 'Preview',
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveAsDraft,
            tooltip: 'Save Draft',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.orange.shade50,
              Colors.white,
              Colors.orange.shade50,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Icon
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orange[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_offer,
                          size: 40,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Create New Promotion',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Boost sales with attractive offers',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Promotion Type Card
                _buildTypeCard(),
                const SizedBox(height: 20),

                // Promotion Details Card
                _buildDetailsCard(),
                const SizedBox(height: 20),

                // Scheduling Card
                _buildSchedulingCard(),
                const SizedBox(height: 20),

                // Budget & Coupon Card
                _buildBudgetCard(),
                const SizedBox(height: 32),

                // Action Buttons
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.category, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Promotion Type',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _promotionType,
              decoration: InputDecoration(
                labelText: 'Select Promotion Type *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.local_offer),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: _promotionTypes
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(_getPromotionIcon(type), color: Colors.orange),
                          const SizedBox(width: 12),
                          Text(type),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _promotionType = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            if (_promotionType == 'Discount')
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[100]!),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Discount Percentage',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${_discountValue.toInt()}%',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Slider(
                      value: _discountValue,
                      min: 5,
                      max: 70,
                      divisions: 13,
                      activeColor: Colors.green,
                      inactiveColor: Colors.green[100],
                      onChanged: (value) {
                        setState(() {
                          _discountValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.edit, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Promotion Details',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Promotion Title *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.title),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a promotion title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.description),
                filled: true,
                fillColor: Colors.grey[50],
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _selectedSeller,
              decoration: InputDecoration(
                labelText: 'Target Seller *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.store),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: _sellers
                  .map(
                    (seller) =>
                        DropdownMenuItem(value: seller, child: Text(seller)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedSeller = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSchedulingCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Promotion Schedule',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Start Date'),
                      ElevatedButton.icon(
                        onPressed: () => _selectDate(context, true),
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          _startDate == null
                              ? 'Select Start Date'
                              : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.orange,
                          minimumSize: const Size(double.infinity, 50),
                          side: BorderSide(color: Colors.orange[300]!),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('End Date'),
                      ElevatedButton.icon(
                        onPressed: () => _selectDate(context, false),
                        icon: const Icon(Icons.event, size: 18),
                        label: Text(
                          _endDate == null
                              ? 'Select End Date'
                              : '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.orange,
                          minimumSize: const Size(double.infinity, 50),
                          side: BorderSide(color: Colors.orange[300]!),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _durationController,
              decoration: InputDecoration(
                labelText: 'Duration (Days)',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.timer),
                suffixText: 'days',
                filled: true,
                fillColor: Colors.grey[50],
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.attach_money, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Budget & Coupon',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _budgetController,
              decoration: InputDecoration(
                labelText: 'Promotion Budget *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.attach_money),
                prefixText: '\$ ',
                filled: true,
                fillColor: Colors.grey[50],
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            if (_promotionType == 'Discount')
              TextFormField(
                controller: _couponCodeController,
                decoration: InputDecoration(
                  labelText: 'Coupon Code (Optional)',
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  prefixIcon: const Icon(Icons.confirmation_number),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.autorenew),
                    onPressed: _generateCouponCode,
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
            const SizedBox(height: 8),

            if (_promotionType == 'Discount')
              Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: Colors.blue),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Generate a unique coupon code for customers',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            label: const Text('Cancel'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: Colors.grey[400]!),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _createPromotion,
            icon: const Icon(Icons.check_circle),
            label: const Text('Create Promotion'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.orange,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _generateCouponCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    String code = 'PROMO${(random % 1000000).toString().padLeft(6, '0')}';

    setState(() {
      _couponCodeController.text = code;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Generated coupon code: $code'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _saveAsDraft() {
    setState(() {
      _status = 'Draft';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Promotion saved as draft'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _previewPromotion() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Promotion Preview'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[100]!),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.local_offer,
                      size: 40,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _titleController.text.isNotEmpty
                          ? _titleController.text
                          : '[Promotion Title]',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    if (_promotionType == 'Discount')
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          '${_discountValue.toInt()}% OFF',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    const SizedBox(height: 12),
                    Text(
                      _descriptionController.text.isNotEmpty
                          ? _descriptionController.text
                          : '[Promotion Description]',
                      style: TextStyle(color: Colors.grey[700]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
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

  void _createPromotion() {
    if (_formKey.currentState!.validate()) {
      final promotionData = {
        'title': _titleController.text,
        'type': _promotionType,
        'discount': _promotionType == 'Discount' ? _discountValue : null,
        'seller': _selectedSeller,
        'budget': _budgetController.text,
        'duration': _durationController.text,
        'startDate': _startDate,
        'endDate': _endDate,
        'couponCode': _couponCodeController.text,
        'status': 'Active',
      };

      print('Promotion created: $promotionData');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Promotion created successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  IconData _getPromotionIcon(String type) {
    switch (type) {
      case 'Discount':
        return Icons.percent;
      case 'Featured':
        return Icons.star;
      case 'Top Seller':
        return Icons.emoji_events;
      case 'Sponsored':
        return Icons.attach_money;
      case 'Free Shipping':
        return Icons.local_shipping;
      case 'Buy One Get One':
        return Icons.redeem;
      case 'Bundle Deal':
        return Icons.inventory;
      case 'Limited Time Offer':
        return Icons.timer;
      default:
        return Icons.local_offer;
    }
  }
}
