// create_ad_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateAdScreen extends StatefulWidget {
  const CreateAdScreen({super.key});

  @override
  State<CreateAdScreen> createState() => _CreateAdScreenState();
}

class _CreateAdScreenState extends State<CreateAdScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _targetUrlController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _adType = 'Banner';
  String _targetAudience = 'All Users';
  DateTime? _startDate;
  DateTime? _endDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  File? _adImage;
  String _status = 'Draft';
  double _progressValue = 0.3;

  final List<String> _adTypes = [
    'Banner',
    'Popup',
    'Sponsored',
    'Featured',
    'Video Ad',
    'Carousel',
    'Native Ad',
    'Sidebar',
  ];

  final List<String> _targetAudiences = [
    'All Users',
    'Sellers Only',
    'Buyers Only',
    'New Users',
    'Premium Users',
    'By Location',
    'By Category',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Ad'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveAsDraft,
            tooltip: 'Save as Draft',
          ),
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: _previewAd,
            tooltip: 'Preview Ad',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Indicator
            LinearProgressIndicator(
              value: _progressValue,
              backgroundColor: Colors.grey[200],
              color: Colors.blue,
              minHeight: 8,
            ),
            const SizedBox(height: 20),

            const Text(
              'Create Platform Advertisement',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Step 1: ${_getCurrentStep()}',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),

            // Image Upload Section
            _buildImageUploadSection(),
            const SizedBox(height: 24),

            // Ad Details
            _buildAdDetailsSection(),
            const SizedBox(height: 24),

            // Targeting & Budget
            _buildTargetingBudgetSection(),
            const SizedBox(height: 24),

            // Scheduling
            _buildSchedulingSection(),
            const SizedBox(height: 32),

            // Action Buttons
            _buildActionButtons(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildImageUploadSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ad Creative',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.upload, size: 18),
                  label: const Text('Upload'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: _adImage == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image, size: 50, color: Colors.grey[400]),
                        const SizedBox(height: 8),
                        Text(
                          'Upload ad image/video',
                          style: TextStyle(color: Colors.grey[500]),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Recommended: 1200x628px',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(_adImage!, fit: BoxFit.cover),
                    ),
            ),
            if (_adImage != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.check_circle, size: 16, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(
                    'Image uploaded successfully',
                    style: TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAdDetailsSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ad Details',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Ad Title *',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.title),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.help_outline, size: 18),
                  onPressed: () =>
                      _showHint('Enter a catchy title for your ad'),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Ad Description',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.description),
                alignLabelWithHint: true,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.help_outline, size: 18),
                  onPressed: () => _showHint('Describe what your ad is about'),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _targetUrlController,
              decoration: InputDecoration(
                labelText: 'Target URL *',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.link),
                hintText: 'https://example.com/product',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.open_in_new, size: 18),
                  onPressed: () {
                    // Open URL validation
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTargetingBudgetSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Targeting & Budget',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _adType,
              decoration: InputDecoration(
                labelText: 'Ad Type *',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.category),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.info_outline, size: 18),
                  onPressed: () => _showAdTypeInfo(),
                ),
              ),
              items: _adTypes
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(_getAdTypeIcon(type), size: 20),
                          const SizedBox(width: 8),
                          Text(type),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _adType = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _targetAudience,
              decoration: InputDecoration(
                labelText: 'Target Audience *',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.people),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.tune, size: 18),
                  onPressed: _showAdvancedTargeting,
                ),
              ),
              items: _targetAudiences
                  .map(
                    (audience) => DropdownMenuItem(
                      value: audience,
                      child: Text(audience),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _targetAudience = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _budgetController,
                    decoration: InputDecoration(
                      labelText: 'Daily Budget (\$) *',
                      border: const OutlineInputBorder(),
                      prefixText: '\$ ',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calculate, size: 18),
                        onPressed: _calculateBudget,
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Total Budget (\$)',
                      border: OutlineInputBorder(),
                      prefixText: '\$ ',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSchedulingSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Scheduling',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Start Date & Time'),
                      ElevatedButton.icon(
                        onPressed: () => _selectDateTime(context, true),
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          _startDate == null
                              ? 'Select Date'
                              : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year} ${_startTime != null ? _startTime!.format(context) : ''}',
                        ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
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
                      const Text('End Date & Time'),
                      ElevatedButton.icon(
                        onPressed: () => _selectDateTime(context, false),
                        icon: const Icon(Icons.event, size: 18),
                        label: Text(
                          _endDate == null
                              ? 'Select Date'
                              : '${_endDate!.day}/${_endDate!.month}/${_endDate!.year} ${_endTime != null ? _endTime!.format(context) : ''}',
                        ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                        ),
                      ),
                    ],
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
            onPressed: _saveAsDraft,
            icon: const Icon(Icons.save),
            label: const Text('Save as Draft'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _createAd,
            icon: const Icon(Icons.check_circle),
            label: const Text('Publish Ad'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _adImage = File(image.path);
        _progressValue = 0.6;
      });
    }
  }

  Future<void> _selectDateTime(BuildContext context, bool isStart) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          if (isStart) {
            _startDate = pickedDate;
            _startTime = pickedTime;
          } else {
            _endDate = pickedDate;
            _endTime = pickedTime;
          }
          _progressValue = 0.8;
        });
      }
    }
  }

  void _saveAsDraft() {
    setState(() {
      _status = 'Draft';
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Ad saved as draft')));
  }

  void _createAd() {
    // Validation
    if (_titleController.text.isEmpty || _budgetController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    setState(() {
      _status = 'Active';
      _progressValue = 1.0;
    });

    // Save to database/API
    final adData = {
      'title': _titleController.text,
      'type': _adType,
      'budget': _budgetController.text,
      'targetAudience': _targetAudience,
      'startDate': _startDate,
      'endDate': _endDate,
      'status': _status,
      'imagePath': _adImage?.path,
    };

    print('Ad created: $adData');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Advertisement created successfully!')),
    );

    Navigator.pop(context);
  }

  void _previewAd() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ad Preview'),
        content: Container(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 300,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _adImage != null
                    ? Image.file(_adImage!, fit: BoxFit.cover)
                    : const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              Text(
                _titleController.text.isNotEmpty
                    ? _titleController.text
                    : '[Ad Title]',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _descriptionController.text.isNotEmpty
                    ? _descriptionController.text
                    : '[Ad Description]',
                style: TextStyle(color: Colors.grey[600]),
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

  void _showHint(String hint) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(hint)));
  }

  void _showAdTypeInfo() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ad Types Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ..._adTypes.map(
              (type) => ListTile(
                leading: Icon(_getAdTypeIcon(type), color: Colors.blue),
                title: Text(type),
                subtitle: Text(_getAdTypeDescription(type)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAdvancedTargeting() {
    // Advanced targeting modal
  }

  void _calculateBudget() {
    // Budget calculation logic
  }

  IconData _getAdTypeIcon(String type) {
    switch (type) {
      case 'Banner':
        return Icons.view_carousel;
      case 'Popup':
        return Icons.open_in_browser;
      case 'Video Ad':
        return Icons.videocam;
      case 'Carousel':
        return Icons.view_carousel;
      case 'Native Ad':
        return Icons.article;
      case 'Sidebar':
        return Icons.view_sidebar;
      default:
        return Icons.ads_click;
    }
  }

  String _getAdTypeDescription(String type) {
    switch (type) {
      case 'Banner':
        return 'Display banner ads on website pages';
      case 'Popup':
        return 'Pop-up ads that appear over content';
      case 'Sponsored':
        return 'Sponsored content in feeds';
      case 'Video Ad':
        return 'Video advertisements';
      case 'Carousel':
        return 'Multiple images in a carousel';
      case 'Native Ad':
        return 'Ads that match platform design';
      case 'Sidebar':
        return 'Sidebar display ads';
      default:
        return 'Standard advertisement';
    }
  }

  String _getCurrentStep() {
    if (_adImage == null) return 'Upload Creative';
    if (_titleController.text.isEmpty) return 'Add Details';
    if (_budgetController.text.isEmpty) return 'Set Budget';
    if (_startDate == null) return 'Schedule Ad';
    return 'Review & Publish';
  }
}
