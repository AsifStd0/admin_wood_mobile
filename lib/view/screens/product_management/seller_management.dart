import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/seller_management/seller_model.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class SellerManagementScreen extends StatefulWidget {
  @override
  _SellerManagementScreenState createState() => _SellerManagementScreenState();
}

class _SellerManagementScreenState extends State<SellerManagementScreen> {
  List<Seller> sellers = [
    Seller(
      id: '1',
      name: 'Sarah Johnson',
      email: 'sarah@timbercraft.com',
      phone: '+1-555-0101',
      businessName: 'TimberCraft Woods',
      businessAddress: '123 Wood St, Portland, OR 97201',
      taxId: 'TAX-123456',
      documents: [
        'https://example.com/license1.pdf',
        'https://example.com/id_verify.pdf',
      ],
      status: 'approved',
      registrationDate: DateTime(2024, 1, 15),
      warningCount: 0,
      rating: 4.8,
      totalOrders: 45,
      totalRevenue: 12500.0,
    ),
    Seller(
      id: '2',
      name: 'Emma Davis',
      email: 'emma@oakworks.com',
      phone: '+1-555-0102',
      businessName: 'OakWorks Furniture',
      businessAddress: '456 Oak Ave, Seattle, WA 98101',
      taxId: 'TAX-123457',
      documents: ['https://example.com/license2.pdf'],
      status: 'pending',
      registrationDate: DateTime(2024, 3, 1),
      warningCount: 0,
      rating: 0.0,
      totalOrders: 0,
      totalRevenue: 0.0,
    ),
    Seller(
      id: '3',
      name: 'Lisa Anderson',
      email: 'lisa@pineforest.com',
      phone: '+1-555-0103',
      businessName: 'Pine Forest Lumber',
      businessAddress: '789 Pine Rd, Denver, CO 80201',
      taxId: 'TAX-123458',
      documents: [
        'https://example.com/license3.pdf',
        'https://example.com/tax_cert.pdf',
      ],
      status: 'approved',
      registrationDate: DateTime(2024, 2, 10),
      warningCount: 1,
      rating: 4.2,
      totalOrders: 23,
      totalRevenue: 8900.0,
    ),
    Seller(
      id: '4',
      name: 'Jennifer Taylor',
      email: 'jennifer@mahogany.com',
      phone: '+1-555-0104',
      businessName: 'Mahogany Specialties',
      businessAddress: '321 Cedar Ln, Miami, FL 33101',
      taxId: 'TAX-123459',
      documents: ['https://example.com/license4.pdf'],
      status: 'rejected',
      registrationDate: DateTime(2024, 3, 5),
      warningCount: 0,
      rating: 0.0,
      totalOrders: 0,
      totalRevenue: 0.0,
    ),
    Seller(
      id: '5',
      name: 'Amanda White',
      email: 'amanda@cedarwood.com',
      phone: '+1-555-0105',
      businessName: 'Cedar Wood Works',
      businessAddress: '654 Maple St, Austin, TX 73301',
      taxId: 'TAX-123460',
      documents: [
        'https://example.com/license5.pdf',
        'https://example.com/business_reg.pdf',
      ],
      status: 'suspended',
      registrationDate: DateTime(2024, 1, 28),
      warningCount: 3,
      rating: 3.5,
      totalOrders: 67,
      totalRevenue: 21500.0,
    ),
  ];

  List<Warning> warnings = [
    Warning(
      id: '1',
      sellerId: '3',
      reason: 'Late shipment on multiple orders',
      date: DateTime(2024, 2, 28),
      issuedBy: 'Admin User',
      severity: 'medium',
    ),
    Warning(
      id: '2',
      sellerId: '5',
      reason: 'Customer complaints about product quality',
      date: DateTime(2024, 3, 10),
      issuedBy: 'Admin User',
      severity: 'high',
    ),
    Warning(
      id: '3',
      sellerId: '5',
      reason: 'Unauthorized product listings',
      date: DateTime(2024, 3, 5),
      issuedBy: 'Admin User',
      severity: 'high',
    ),
    Warning(
      id: '4',
      sellerId: '5',
      reason: 'Incomplete documentation',
      date: DateTime(2024, 2, 15),
      issuedBy: 'Admin User',
      severity: 'low',
    ),
  ];

  String _filter = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  List<Seller> get filteredSellers {
    var filtered = sellers;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((seller) {
        return seller.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            seller.businessName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            seller.email.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply status filter
    if (_filter != 'All') {
      filtered = filtered
          .where((seller) => seller.status == _filter.toLowerCase())
          .toList();
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'suspended':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.pending;
      case 'approved':
        return Icons.verified;
      case 'rejected':
        return Icons.cancel;
      case 'suspended':
        return Icons.pause_circle;
      default:
        return Icons.person;
    }
  }

  void _updateSellerStatus(Seller seller, String newStatus) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      sellers = sellers.map((s) {
        if (s.id == seller.id) {
          return Seller(
            id: s.id,
            name: s.name,
            email: s.email,
            phone: s.phone,
            businessName: s.businessName,
            businessAddress: s.businessAddress,
            taxId: s.taxId,
            documents: s.documents,
            status: newStatus,
            registrationDate: s.registrationDate,
            warningCount: s.warningCount,
            rating: s.rating,
            totalOrders: s.totalOrders,
            totalRevenue: s.totalRevenue,
          );
        }
        return s;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${seller.businessName} status updated to $newStatus'),
        backgroundColor: _getStatusColor(newStatus),
      ),
    );
  }

  void _issueWarning(Seller seller) {
    showDialog(
      context: context,
      builder: (context) => WarningIssueDialog(
        seller: seller,
        onIssue: (reason, severity) => _addWarning(seller, reason, severity),
      ),
    );
  }

  void _addWarning(Seller seller, String reason, String severity) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));

    final newWarning = Warning(
      id: '${warnings.length + 1}',
      sellerId: seller.id,
      reason: reason,
      date: DateTime.now(),
      issuedBy: 'Admin',
      severity: severity,
    );

    setState(() {
      warnings.add(newWarning);
      sellers = sellers.map((s) {
        if (s.id == seller.id) {
          return Seller(
            id: s.id,
            name: s.name,
            email: s.email,
            phone: s.phone,
            businessName: s.businessName,
            businessAddress: s.businessAddress,
            taxId: s.taxId,
            documents: s.documents,
            status: s.status,
            registrationDate: s.registrationDate,
            warningCount: s.warningCount + 1,
            rating: s.rating,
            totalOrders: s.totalOrders,
            totalRevenue: s.totalRevenue,
          );
        }
        return s;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Warning issued to ${seller.businessName}'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Seller Management', showBackButton: false),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: _isLoading
            ? _buildLoadingScreen()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics
                    _buildStatisticsGrid(),
                    const SizedBox(height: 24),

                    // Search and Filters
                    _buildSearchAndFilters(),
                    const SizedBox(height: 20),

                    // Sellers List Header
                    _buildListHeader(),
                    const SizedBox(height: 16),

                    // Sellers List
                    _buildSellersList(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Updating seller...'),
        ],
      ),
    );
  }

  Widget _buildStatisticsGrid() {
    final totalSellers = sellers.length;
    final pendingSellers = sellers.where((s) => s.status == 'pending').length;
    final approvedSellers = sellers.where((s) => s.status == 'approved').length;
    final warnedSellers = sellers.where((s) => s.warningCount > 0).length;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          'Total Sellers',
          totalSellers.toString(),
          Icons.people_alt,
          Colors.blue,
        ),
        _buildStatCard(
          'Pending Review',
          pendingSellers.toString(),
          Icons.pending,
          Colors.orange,
        ),
        _buildStatCard(
          'Approved',
          approvedSellers.toString(),
          Icons.verified,
          Colors.green,
        ),
        _buildStatCard(
          'With Warnings',
          warnedSellers.toString(),
          Icons.warning,
          Colors.red,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Column(
      children: [
        // Search Bar
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey[400]),
              ),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search sellers by name, business, or email...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.clear, size: 18),
                  onPressed: () => setState(() => _searchQuery = ''),
                ),
            ],
          ),
        ),
        SizedBox(height: 16),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Pending', 'Approved', 'Rejected', 'Suspended']
                .map(
                  (type) => Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(type),
                      selected: _filter == type,
                      onSelected: (selected) => setState(() => _filter = type),
                      selectedColor: Colors.blue,
                      labelStyle: TextStyle(
                        color: _filter == type
                            ? Colors.white
                            : Colors.grey[700],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildListHeader() {
    return Row(
      children: [
        Text(
          'Sellers (${filteredSellers.length})',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildSellersList() {
    final displaySellers = filteredSellers;

    return displaySellers.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displaySellers.length,
            itemBuilder: (context, index) {
              final seller = displaySellers[index];
              final sellerWarnings = warnings
                  .where((w) => w.sellerId == seller.id)
                  .toList();
              return _buildSellerCard(seller, sellerWarnings);
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.people_alt_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No sellers found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildSellerCard(Seller seller, List<Warning> sellerWarnings) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showSellerDetails(seller, sellerWarnings),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: Text(seller.name[0]),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            seller.businessName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            seller.name,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(seller.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getStatusIcon(seller.status),
                            size: 12,
                            color: _getStatusColor(seller.status),
                          ),
                          SizedBox(width: 4),
                          Text(
                            seller.status.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: _getStatusColor(seller.status),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Stats
                Row(
                  children: [
                    _buildSellerStat('Orders', seller.totalOrders.toString()),
                    _buildSellerStat(
                      'Revenue',
                      '\$${seller.totalRevenue.toStringAsFixed(0)}',
                    ),
                    _buildSellerStat(
                      'Rating',
                      seller.rating.toStringAsFixed(1),
                    ),
                    _buildSellerStat(
                      'Warnings',
                      seller.warningCount.toString(),
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Action Buttons
                Row(
                  children: [
                    if (seller.status == 'pending') ...[
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _updateSellerStatus(seller, 'approved'),
                          icon: Icon(Icons.check, size: 16),
                          label: Text('APPROVE'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _updateSellerStatus(seller, 'rejected'),
                          icon: Icon(Icons.close, size: 16),
                          label: Text('REJECT'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: BorderSide(color: Colors.red),
                          ),
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _showSellerDetails(seller, sellerWarnings),
                          icon: Icon(Icons.visibility, size: 16),
                          label: Text('VIEW'),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _issueWarning(seller),
                          icon: Icon(Icons.warning, size: 16),
                          label: Text('WARN'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.orange,
                            side: BorderSide(color: Colors.orange),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSellerStat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ],
      ),
    );
  }

  void _showSellerDetails(Seller seller, List<Warning> sellerWarnings) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SellerDetailBottomSheet(
        seller: seller,
        warnings: sellerWarnings,
        onStatusUpdate: (newStatus) => _updateSellerStatus(seller, newStatus),
        onIssueWarning: () => _issueWarning(seller),
      ),
    );
  }
}

// Seller Detail Bottom Sheet
class SellerDetailBottomSheet extends StatelessWidget {
  final Seller seller;
  final List<Warning> warnings;
  final Function(String) onStatusUpdate;
  final VoidCallback onIssueWarning;

  const SellerDetailBottomSheet({
    Key? key,
    required this.seller,
    required this.warnings,
    required this.onStatusUpdate,
    required this.onIssueWarning,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                    child: Text(
                      seller.name[0],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          seller.businessName,
                          style: TextStyle(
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
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Status and Actions
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(seller.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      seller.status.toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(seller.status),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Spacer(),
                  if (seller.status == 'pending')
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            onStatusUpdate('approved');
                            Navigator.pop(context);
                          },
                          child: Text('APPROVE'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                        ),
                        SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () {
                            onStatusUpdate('rejected');
                            Navigator.pop(context);
                          },
                          child: Text('REJECT'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                        ),
                      ],
                    )
                  else
                    OutlinedButton(
                      onPressed: onIssueWarning,
                      child: Text('ISSUE WARNING'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 20),

              // Business Information
              Text(
                'Business Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              _buildInfoItem('Email', seller.email, Icons.email),
              _buildInfoItem('Phone', seller.phone, Icons.phone),
              _buildInfoItem('Tax ID', seller.taxId, Icons.business_center),
              _buildInfoItem(
                'Address',
                seller.businessAddress,
                Icons.location_on,
              ),
              _buildInfoItem(
                'Registered',
                _formatDate(seller.registrationDate),
                Icons.calendar_today,
              ),
              SizedBox(height: 20),

              // Statistics
              Text(
                'Performance',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _buildPerformanceItem(
                    'Total Orders',
                    seller.totalOrders.toString(),
                    Icons.shopping_cart,
                  ),
                  _buildPerformanceItem(
                    'Total Revenue',
                    '\$${seller.totalRevenue.toStringAsFixed(0)}',
                    Icons.attach_money,
                  ),
                  _buildPerformanceItem(
                    'Rating',
                    seller.rating.toStringAsFixed(1),
                    Icons.star,
                  ),
                  _buildPerformanceItem(
                    'Warnings',
                    seller.warningCount.toString(),
                    Icons.warning,
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Warnings Section
              if (warnings.isNotEmpty) ...[
                Text(
                  'Warnings (${warnings.length})',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 12),
                ...warnings.map((warning) => _buildWarningItem(warning)),
              ],

              // Documents Section
              Text(
                'Documents (${seller.documents.length})',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              ...seller.documents.map((doc) => _buildDocumentItem(doc)),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 8),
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
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceItem(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildWarningItem(Warning warning) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getWarningColor(warning.severity).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getWarningColor(warning.severity).withOpacity(0.3),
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
                  color: _getWarningColor(warning.severity),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  warning.severity.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Spacer(),
              Text(
                _formatDate(warning.date),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(warning.reason, style: TextStyle(fontSize: 14)),
          SizedBox(height: 4),
          Text(
            'Issued by: ${warning.issuedBy}',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentItem(String docUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.description, color: Colors.blue),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              docUrl.split('/').last,
              style: TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(Icons.visibility, size: 18),
            onPressed: () {
              // Implement document viewing
            },
          ),
          IconButton(
            icon: Icon(Icons.download, size: 18),
            onPressed: () {
              // Implement document download
            },
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'suspended':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Color _getWarningColor(String severity) {
    switch (severity) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow[700]!;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Warning Issue Dialog
class WarningIssueDialog extends StatefulWidget {
  final Seller seller;
  final Function(String, String) onIssue;

  const WarningIssueDialog({
    Key? key,
    required this.seller,
    required this.onIssue,
  }) : super(key: key);

  @override
  _WarningIssueDialogState createState() => _WarningIssueDialogState();
}

class _WarningIssueDialogState extends State<WarningIssueDialog> {
  final _reasonController = TextEditingController();
  String _selectedSeverity = 'medium';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Issue Warning to ${widget.seller.businessName}'),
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
            decoration: InputDecoration(labelText: 'Severity'),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _reasonController,
            decoration: InputDecoration(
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
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_reasonController.text.isNotEmpty) {
              widget.onIssue(_reasonController.text, _selectedSeverity);
              Navigator.pop(context);
            }
          },
          child: Text('Issue Warning'),
        ),
      ],
    );
  }
}
