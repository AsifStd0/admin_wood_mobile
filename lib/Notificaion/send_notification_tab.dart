import 'package:flutter/material.dart';

class SendNotificationTab extends StatefulWidget {
  const SendNotificationTab({super.key});

  @override
  _SendNotificationTabState createState() => _SendNotificationTabState();
}

class _SendNotificationTabState extends State<SendNotificationTab> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();

  String _selectedAudience = 'all'; // all, sellers, buyers, specific
  List<String> _selectedCategories = [];
  bool _isScheduled = false;
  DateTime? _scheduleDate;
  bool _isLoading = false;

  final List<String> _categories = [
    'Fruits & Vegetables',
    'Dairy & Eggs',
    'Meat & Fish',
    'Bakery',
    'Beverages',
    'Snacks',
    'Household',
    'Personal Care',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Audience Selection
            _buildAudienceSection(),
            const SizedBox(height: 24),

            // Notification Content
            _buildContentSection(),
            const SizedBox(height: 24),

            // Category Filter (if audience is all or buyers)
            if (_selectedAudience == 'all' || _selectedAudience == 'buyers')
              _buildCategorySection(),

            // Scheduling
            _buildScheduleSection(),
            const SizedBox(height: 32),

            // Send Button
            _buildSendButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildAudienceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Send To',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildAudienceChip('All Users', 'all', Icons.people_alt_rounded),
            _buildAudienceChip('Sellers Only', 'sellers', Icons.store_rounded),
            _buildAudienceChip(
              'Buyers Only',
              'buyers',
              Icons.shopping_cart_rounded,
            ),
            _buildAudienceChip(
              'Specific Users',
              'specific',
              Icons.person_rounded,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAudienceChip(String label, String value, IconData icon) {
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 16), const SizedBox(width: 4), Text(label)],
      ),
      selected: _selectedAudience == value,
      onSelected: (selected) {
        setState(() {
          _selectedAudience = value;
        });
      },
      backgroundColor: Colors.grey[100],
      selectedColor: Colors.blue.withOpacity(0.2),
      checkmarkColor: Colors.blue,
    );
  }

  Widget _buildContentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notification Content',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _titleController,
          decoration: InputDecoration(
            labelText: 'Title',
            hintText: 'e.g., New Offers Available!',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a title';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _messageController,
          maxLines: 4,
          decoration: InputDecoration(
            labelText: 'Message',
            hintText: 'e.g., Check out our latest grocery deals...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.grey[50],
            alignLabelWithHint: true,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a message';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          'Target Categories (Optional)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Send only to users interested in these categories',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _categories.map((category) {
            return FilterChip(
              label: Text(category),
              selected: _selectedCategories.contains(category),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedCategories.add(category);
                  } else {
                    _selectedCategories.remove(category);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildScheduleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Schedule',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Switch(
              value: _isScheduled,
              onChanged: (value) {
                setState(() {
                  _isScheduled = value;
                });
              },
            ),
            const SizedBox(width: 8),
            Text(
              'Schedule for later',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
        if (_isScheduled) ...[
          const SizedBox(height: 16),
          InkWell(
            onTap: _pickScheduleDate,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_rounded, color: Colors.grey[600]),
                  const SizedBox(width: 12),
                  Text(
                    _scheduleDate == null
                        ? 'Select date & time'
                        : '${_scheduleDate!.day}/${_scheduleDate!.month}/${_scheduleDate!.year} ${_scheduleDate!.hour}:${_scheduleDate!.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      color: _scheduleDate == null
                          ? Colors.grey[500]
                          : Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSendButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _sendNotification,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                _isScheduled ? 'Schedule Notification' : 'Send Now',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  void _pickScheduleDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2025),
    );

    if (date != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _scheduleDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _sendNotification() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isScheduled
                ? 'Notification scheduled successfully!'
                : 'Notification sent successfully!',
          ),
          backgroundColor: Colors.green,
        ),
      );

      // Reset form
      _titleController.clear();
      _messageController.clear();
      _selectedCategories.clear();
      _isScheduled = false;
      _scheduleDate = null;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}
