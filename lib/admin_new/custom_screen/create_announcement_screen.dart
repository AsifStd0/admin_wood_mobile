// create_announcement_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucment_provider.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/announcement_model.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  final String? announcementId; // For editing

  const CreateAnnouncementScreen({super.key, this.announcementId});

  @override
  State<CreateAnnouncementScreen> createState() =>
      _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String _announcementType = 'General';
  List<String> _selectedRecipients = ['All Users'];
  bool _sendEmail = true;
  bool _sendPush = true;
  bool _scheduleForLater = false;
  DateTime? _scheduleDate;
  TimeOfDay? _scheduleTime;
  String _priority = 'Normal';
  bool _isLoading = false;

  final List<String> _announcementTypes = [
    'General',
    'Urgent',
    'Promotion',
    'Update',
    'Maintenance',
    'Warning',
    'Welcome',
    'Reminder',
  ];

  final List<String> _recipientOptions = [
    'All Users',
    'Sellers Only',
    'Buyers Only',
    'New Users',
    'Active Users',
    'Inactive Users',
    'Premium Users',
    'Specific Groups',
  ];

  final List<String> _priorities = ['Low', 'Normal', 'High', 'Critical'];

  @override
  void initState() {
    super.initState();
    // Load announcement data if editing
    if (widget.announcementId != null) {
      _loadAnnouncementData();
    }
  }

  Future<void> _loadAnnouncementData() async {
    final dashboardService = locator<DashboardService>();

    try {
      final announcement = await dashboardService.getAnnouncementById(
        widget.announcementId!,
      );

      if (announcement != null && mounted) {
        setState(() {
          _titleController.text = announcement.title;
          _messageController.text = announcement.message;
          _announcementType = announcement.type;
          _priority = announcement.priority;
          _selectedRecipients = announcement.recipients;
          _sendEmail = announcement.sendEmail;
          _sendPush = announcement.sendPush;
          _scheduleForLater = announcement.status == 'draft';
        });
      }
    } catch (e) {
      // Announcement not found, handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load announcement: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Announcement'),
        backgroundColor: Colors.purple[50],
        foregroundColor: Colors.purple[800],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: _previewAnnouncement,
            tooltip: 'Preview',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.white,
              Colors.purple.shade50,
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
                          color: Colors.purple[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.announcement,
                          size: 40,
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Send Announcement',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Communicate important updates to users',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Announcement Details Card
                _buildDetailsCard(),
                const SizedBox(height: 20),

                // Recipients Card
                _buildRecipientsCard(),
                const SizedBox(height: 20),

                // Scheduling Card
                if (_scheduleForLater) _buildSchedulingCard(),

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
                Icon(Icons.edit, color: Colors.purple, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Announcement Details',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Announcement Title *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.title),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter announcement title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _announcementType,
              decoration: InputDecoration(
                labelText: 'Announcement Type *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.category),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: _announcementTypes
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(
                            _getAnnouncementIcon(type),
                            color: _getAnnouncementColor(type),
                          ),
                          const SizedBox(width: 12),
                          Text(type),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _announcementType = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _messageController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Message *',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.message),
                filled: true,
                fillColor: Colors.grey[50],
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter announcement message';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _priority,
              decoration: InputDecoration(
                labelText: 'Priority Level',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                prefixIcon: const Icon(Icons.priority_high),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: _priorities
                  .map(
                    (priority) => DropdownMenuItem(
                      value: priority,
                      child: Row(
                        children: [
                          Icon(
                            _getPriorityIcon(priority),
                            color: _getPriorityColor(priority),
                          ),
                          const SizedBox(width: 12),
                          Text(priority),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _priority = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipientsCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.people, color: Colors.purple, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Select Recipients',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                const Spacer(),
                Chip(
                  label: Text('${_selectedRecipients.length} selected'),
                  backgroundColor: Colors.purple[100],
                  labelStyle: const TextStyle(color: Colors.purple),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _recipientOptions.map((recipient) {
                final isSelected = _selectedRecipients.contains(recipient);
                return ChoiceChip(
                  label: Text(recipient),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedRecipients.add(recipient);
                      } else {
                        _selectedRecipients.remove(recipient);
                      }
                    });
                  },
                  selectedColor: Colors.purple[100],
                  backgroundColor: Colors.grey[100],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.purple : Colors.grey[700],
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected ? Colors.purple : Colors.grey[300]!,
                    ),
                  ),
                );
              }).toList(),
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
                Icon(Icons.calendar_today, color: Colors.purple, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Schedule Delivery',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _selectDate(context),
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _scheduleDate == null
                          ? 'Select Date'
                          : '${_scheduleDate!.day}/${_scheduleDate!.month}/${_scheduleDate!.year}',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,
                      minimumSize: const Size(double.infinity, 50),
                      side: BorderSide(color: Colors.purple[300]!),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _selectTime(context),
                    icon: const Icon(Icons.access_time, size: 18),
                    label: Text(
                      _scheduleTime == null
                          ? 'Select Time'
                          : _scheduleTime!.format(context),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,
                      minimumSize: const Size(double.infinity, 50),
                      side: BorderSide(color: Colors.purple[300]!),
                    ),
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
            onPressed: _isLoading ? null : _sendAnnouncement,
            icon: _isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(Icons.send),
            label: Text(
              widget.announcementId != null
                  ? 'Update'
                  : _scheduleForLater
                  ? 'Save Draft'
                  : 'Send Now',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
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

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.purple,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _scheduleDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        _scheduleTime = picked;
      });
    }
  }

  void _previewAnnouncement() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Announcement Preview'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _getAnnouncementColor(
                    _announcementType,
                  ).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getAnnouncementColor(
                      _announcementType,
                    ).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _getAnnouncementIcon(_announcementType),
                      size: 40,
                      color: _getAnnouncementColor(_announcementType),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _getAnnouncementColor(_announcementType),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _announcementType.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _titleController.text.isNotEmpty
                          ? _titleController.text
                          : '[Announcement Title]',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _messageController.text.isNotEmpty
                          ? _messageController.text
                          : '[Announcement Message]',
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

  Future<void> _sendAnnouncement() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final provider = context.read<AnnouncementProvider>();

    // Prepare announcement data
    final announcementData = <String, dynamic>{
      'title': _titleController.text,
      'type': _announcementType,
      'message': _messageController.text,
      'recipients': _selectedRecipients,
      'sendEmail': _sendEmail,
      'sendPush': _sendPush,
      'priority': _priority,
    };

    // Only include status for new announcements, not for updates
    if (widget.announcementId == null) {
      announcementData['status'] = _scheduleForLater ? 'draft' : 'sent';
    }

    try {
      AnnouncementModel? result;
      if (widget.announcementId != null) {
        // Update existing announcement (without status field)
        result = await provider.updateAnnouncement(
          widget.announcementId!,
          announcementData,
        );
      } else {
        // Create new announcement (with status field)
        result = await provider.createAnnouncement(announcementData);
      }

      if (mounted) {
        setState(() => _isLoading = false);

        if (result != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.announcementId != null
                    ? 'Announcement updated successfully!'
                    : _scheduleForLater
                    ? 'Announcement saved as draft!'
                    : 'Announcement sent successfully!',
              ),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context, true);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.announcementId != null
                    ? 'Failed to update announcement'
                    : 'Failed to create announcement',
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Color _getAnnouncementColor(String type) {
    switch (type) {
      case 'Urgent':
        return Colors.red;
      case 'Warning':
        return Colors.orange;
      case 'Promotion':
        return Colors.green;
      case 'Maintenance':
        return Colors.blue;
      case 'Update':
        return Colors.teal;
      default:
        return Colors.purple;
    }
  }

  IconData _getAnnouncementIcon(String type) {
    switch (type) {
      case 'Urgent':
        return Icons.warning;
      case 'Warning':
        return Icons.error;
      case 'Promotion':
        return Icons.local_offer;
      case 'Maintenance':
        return Icons.build;
      case 'Update':
        return Icons.update;
      case 'Welcome':
        return Icons.emoji_emotions;
      case 'Reminder':
        return Icons.notifications;
      default:
        return Icons.announcement;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Critical':
        return Colors.red;
      case 'High':
        return Colors.orange;
      case 'Normal':
        return Colors.blue;
      case 'Low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getPriorityIcon(String priority) {
    switch (priority) {
      case 'Critical':
        return Icons.error;
      case 'High':
        return Icons.priority_high;
      case 'Normal':
        return Icons.check_circle;
      case 'Low':
        return Icons.low_priority;
      default:
        return Icons.circle;
    }
  }
}
