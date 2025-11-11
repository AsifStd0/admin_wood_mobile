import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class PaymentManagementScreen extends StatefulWidget {
  @override
  _PaymentManagementScreenState createState() =>
      _PaymentManagementScreenState();
}

class _PaymentManagementScreenState extends State<PaymentManagementScreen> {
  List<Payment> payments = [
    Payment(
      id: 'PAY-001',
      orderId: 'ORD-001',
      userId: '1',
      userName: 'John Smith',
      amount: 1200.0,
      paymentMethod: 'Credit Card',
      status: 'success',
      paymentDate: DateTime(2024, 3, 10),
      transactionId: 'TXN-123456',
    ),
    Payment(
      id: 'PAY-002',
      orderId: 'ORD-002',
      userId: '3',
      userName: 'Mike Wilson',
      amount: 425.0,
      paymentMethod: 'PayPal',
      status: 'success',
      paymentDate: DateTime(2024, 3, 12),
      transactionId: 'TXN-123457',
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  // Mobile-optimized responsive helper methods
  double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    // Mobile-first approach - scale based on screen width
    if (width < 350) return size * 0.8; // Very small phones
    if (width < 400) return size * 0.9; // Small phones
    return size; // Normal phones
  }

  double _getFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;

    // Mobile-optimized font scaling
    if (width < 350) return size * 0.8;
    if (width < 400) return size * 0.9;
    return size;
  }

  List<Payment> get filteredPayments {
    var filtered = payments;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (payment) =>
                payment.transactionId.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                payment.userName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                payment.orderId.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    if (filter != 'All') {
      filtered = filtered
          .where((payment) => payment.status == filter.toLowerCase())
          .toList();
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'success':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      case 'refunded':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Payment Management'),

      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Statistics - Mobile optimized layout
              _buildMobileStatistics(context),
              SizedBox(height: _getResponsiveSize(context, 16)),

              // Search and Filters
              _buildMobileFilters(context),
              SizedBox(height: _getResponsiveSize(context, 16)),

              // Payments List (Mobile-friendly instead of table)
              Expanded(child: _buildMobilePaymentsList(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileStatistics(BuildContext context) {
    final totalPayments = payments.length;
    final successfulPayments = payments
        .where((p) => p.status == 'success')
        .length;
    final pendingPayments = payments.where((p) => p.status == 'pending').length;
    final totalRevenue = payments
        .where((p) => p.status == 'success')
        .fold(0.0, (sum, payment) => sum + payment.amount);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildMobileStatCard(
            context,
            'Total Payments',
            totalPayments.toString(),
            Icons.payment,
            Colors.blue,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildMobileStatCard(
            context,
            'Successful',
            successfulPayments.toString(),
            Icons.check_circle,
            Colors.green,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildMobileStatCard(
            context,
            'Pending',
            pendingPayments.toString(),
            Icons.pending,
            Colors.orange,
          ),
          SizedBox(width: _getResponsiveSize(context, 12)),
          _buildMobileStatCard(
            context,
            'Revenue',
            '\$${totalRevenue.toStringAsFixed(0)}',
            Icons.attach_money,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildMobileStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 120,
      padding: EdgeInsets.all(_getResponsiveSize(context, 12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(_getResponsiveSize(context, 8)),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: _getFontSize(context, 18)),
          ),
          SizedBox(height: _getResponsiveSize(context, 8)),
          Text(
            value,
            style: TextStyle(
              fontSize: _getFontSize(context, 16),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: _getResponsiveSize(context, 4)),
          Text(
            title,
            style: TextStyle(
              fontSize: _getFontSize(context, 12),
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMobileFilters(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Container(
          height: _getResponsiveSize(context, 50),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              _getResponsiveSize(context, 12),
            ),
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
                padding: EdgeInsets.only(left: _getResponsiveSize(context, 16)),
                child: Icon(
                  Icons.search,
                  color: Colors.grey,
                  size: _getFontSize(context, 20),
                ),
              ),
              SizedBox(width: _getResponsiveSize(context, 8)),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search payments...',
                    hintStyle: TextStyle(fontSize: _getFontSize(context, 16)),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(fontSize: _getFontSize(context, 16)),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: _getResponsiveSize(context, 12)),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Success', 'Pending', 'Failed']
                .map(
                  (type) => Padding(
                    padding: EdgeInsets.only(
                      right: _getResponsiveSize(context, 8),
                    ),
                    child: ChoiceChip(
                      label: Text(
                        type,
                        style: TextStyle(fontSize: _getFontSize(context, 14)),
                      ),
                      selected: filter == type,
                      onSelected: (selected) => setState(() => filter = type),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMobilePaymentsList(BuildContext context) {
    final displayPayments = filteredPayments;

    return displayPayments.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.payment_outlined,
                  size: _getFontSize(context, 64),
                  color: Colors.grey[300],
                ),
                SizedBox(height: _getResponsiveSize(context, 16)),
                Text(
                  'No payments found',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 18),
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: _getResponsiveSize(context, 8)),
                Text(
                  'Try adjusting your search or filters',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 14),
                    color: Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : ListView.separated(
            itemCount: displayPayments.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: _getResponsiveSize(context, 8)),
            itemBuilder: (context, index) {
              final payment = displayPayments[index];
              return _buildPaymentCard(context, payment);
            },
          );
  }

  Widget _buildPaymentCard(BuildContext context, Payment payment) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with Transaction ID and Status
            Row(
              children: [
                Expanded(
                  child: Text(
                    payment.transactionId,
                    style: TextStyle(
                      fontSize: _getFontSize(context, 16),
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: _getResponsiveSize(context, 12),
                    vertical: _getResponsiveSize(context, 6),
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(payment.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      _getResponsiveSize(context, 20),
                    ),
                  ),
                  child: Text(
                    payment.status.toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(payment.status),
                      fontSize: _getFontSize(context, 12),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: _getResponsiveSize(context, 12)),

            // User and Amount row
            Row(
              children: [
                Icon(
                  Icons.person,
                  size: _getFontSize(context, 16),
                  color: Colors.grey,
                ),
                SizedBox(width: _getResponsiveSize(context, 8)),
                Expanded(
                  child: Text(
                    payment.userName,
                    style: TextStyle(fontSize: _getFontSize(context, 14)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '\$${payment.amount.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 16),
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: _getResponsiveSize(context, 8)),

            // Payment method and date row
            Row(
              children: [
                Icon(
                  Icons.credit_card,
                  size: _getFontSize(context, 14),
                  color: Colors.grey,
                ),
                SizedBox(width: _getResponsiveSize(context, 8)),
                Text(
                  payment.paymentMethod,
                  style: TextStyle(
                    fontSize: _getFontSize(context, 14),
                    color: Colors.grey[600],
                  ),
                ),
                Spacer(),
                Icon(
                  Icons.calendar_today,
                  size: _getFontSize(context, 14),
                  color: Colors.grey,
                ),
                SizedBox(width: _getResponsiveSize(context, 4)),
                Text(
                  '${payment.paymentDate.day}/${payment.paymentDate.month}/${payment.paymentDate.year}',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 14),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),

            // Order ID
            SizedBox(height: _getResponsiveSize(context, 8)),
            Row(
              children: [
                Icon(
                  Icons.receipt,
                  size: _getFontSize(context, 14),
                  color: Colors.grey,
                ),
                SizedBox(width: _getResponsiveSize(context, 8)),
                Text(
                  'Order: ${payment.orderId}',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 14),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
