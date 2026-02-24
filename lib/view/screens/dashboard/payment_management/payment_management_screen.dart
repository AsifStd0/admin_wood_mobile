import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/other_model.dart';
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
    Payment(
      id: 'PAY-003',
      orderId: 'ORD-003',
      userId: '5',
      userName: 'Robert Brown',
      amount: 520.0,
      paymentMethod: 'Bank Transfer',
      status: 'pending',
      paymentDate: DateTime(2024, 3, 14),
      transactionId: 'TXN-123458',
    ),
    Payment(
      id: 'PAY-004',
      orderId: 'ORD-004',
      userId: '7',
      userName: 'David Miller',
      amount: 450.0,
      paymentMethod: 'Credit Card',
      status: 'failed',
      paymentDate: DateTime(2024, 3, 15),
      transactionId: 'TXN-123459',
    ),
    Payment(
      id: 'PAY-005',
      orderId: 'ORD-005',
      userId: '9',
      userName: 'Christopher Lee',
      amount: 1140.0,
      paymentMethod: 'PayPal',
      status: 'refunded',
      paymentDate: DateTime(2024, 3, 8),
      transactionId: 'TXN-123460',
    ),
    Payment(
      id: 'PAY-006',
      orderId: 'ORD-006',
      userId: '2',
      userName: 'Sarah Johnson',
      amount: 780.0,
      paymentMethod: 'Credit Card',
      status: 'success',
      paymentDate: DateTime(2024, 3, 16),
      transactionId: 'TXN-123461',
    ),
  ];

  String filter = 'All';
  String searchQuery = '';
  bool _isLoading = false;
  String _sortBy = 'date';

  List<Payment> get filteredPayments {
    var filtered = payments;

    // Apply search filter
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
                ) ||
                payment.paymentMethod.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply status filter
    if (filter != 'All') {
      filtered = filtered
          .where((payment) => payment.status == filter.toLowerCase())
          .toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'amount':
          return b.amount.compareTo(a.amount);
        case 'user':
          return a.userName.compareTo(b.userName);
        default:
          return b.paymentDate.compareTo(a.paymentDate);
      }
    });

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

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'success':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'failed':
        return Icons.error;
      case 'refunded':
        return Icons.refresh;
      default:
        return Icons.payment;
    }
  }

  IconData _getPaymentMethodIcon(String method) {
    switch (method.toLowerCase()) {
      case 'credit card':
        return Icons.credit_card;
      case 'paypal':
        return Icons.payment;
      case 'bank transfer':
        return Icons.account_balance;
      case 'cash':
        return Icons.money;
      default:
        return Icons.payment;
    }
  }

  void _processRefund(Payment payment) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 800));

    setState(() {
      payments = payments.map((p) {
        if (p.id == payment.id) {
          return Payment(
            id: p.id,
            orderId: p.orderId,
            userId: p.userId,
            userName: p.userName,
            amount: p.amount,
            paymentMethod: p.paymentMethod,
            status: 'refunded',
            paymentDate: p.paymentDate,
            transactionId: p.transactionId,
          );
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Refund processed for ${payment.transactionId}'),
        backgroundColor: Colors.blue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _retryPayment(Payment payment) async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(milliseconds: 600));

    setState(() {
      payments = payments.map((p) {
        if (p.id == payment.id) {
          return Payment(
            id: p.id,
            orderId: p.orderId,
            userId: p.userId,
            userName: p.userName,
            amount: p.amount,
            paymentMethod: p.paymentMethod,
            status: 'success',
            paymentDate: DateTime.now(),
            transactionId: 'TXN-${DateTime.now().millisecondsSinceEpoch}',
          );
        }
        return p;
      }).toList();
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Payment retried successfully'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Payment Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: _isLoading
            ? _buildLoadingScreen()
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Grid
                    _buildStatisticsGrid(),
                    const SizedBox(height: 24),

                    // Search and Filters
                    _buildSearchAndFilters(),
                    const SizedBox(height: 20),

                    // Payments List Header
                    _buildListHeader(),
                    const SizedBox(height: 16),

                    // Payments List
                    _buildPaymentsList(),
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
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          SizedBox(height: 16),
          Text(
            'Processing payment...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsGrid() {
    final totalPayments = payments.length;
    final successfulPayments = payments
        .where((p) => p.status == 'success')
        .length;
    final pendingPayments = payments.where((p) => p.status == 'pending').length;
    final failedPayments = payments.where((p) => p.status == 'failed').length;
    final totalRevenue = payments
        .where((p) => p.status == 'success')
        .fold(0.0, (sum, payment) => sum + payment.amount);
    final successRate = totalPayments > 0
        ? (successfulPayments / totalPayments * 100)
        : 0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _buildAdvancedStatCard(
          'Total Payments',
          totalPayments.toString(),
          Icons.payment_outlined,
          Colors.blue,
          '+15% from last month',
        ),
        _buildAdvancedStatCard(
          'Successful',
          successfulPayments.toString(),
          Icons.check_circle_outline,
          Colors.green,
          '${successRate.toStringAsFixed(1)}% success rate',
        ),
        _buildAdvancedStatCard(
          'Pending',
          pendingPayments.toString(),
          Icons.pending_actions_outlined,
          Colors.orange,
          '${(pendingPayments / totalPayments * 100).toStringAsFixed(1)}% pending',
        ),
        _buildAdvancedStatCard(
          'Revenue',
          '\$${totalRevenue.toStringAsFixed(0)}',
          Icons.attach_money_outlined,
          Colors.purple,
          'Total processed amount',
        ),
      ],
    );
  }

  Widget _buildAdvancedStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              SizedBox(width: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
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
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey[400], size: 20),
              ),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText:
                        'Search payments by transaction ID, user, or order...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                  ),
                ),
              ),
              if (searchQuery.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.clear, size: 18, color: Colors.grey[400]),
                  onPressed: () => setState(() => searchQuery = ''),
                ),
            ],
          ),
        ),
        SizedBox(height: 16),

        // Filter and Sort Row
        Row(
          children: [
            // Filter Chips
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['All', 'Success', 'Pending', 'Failed', 'Refunded']
                      .map(
                        (type) => Container(
                          margin: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(type),
                            selected: filter == type,
                            onSelected: (selected) =>
                                setState(() => filter = type),
                            selectedColor: Colors.blue,
                            labelStyle: TextStyle(
                              color: filter == type
                                  ? Colors.white
                                  : Colors.grey[700],
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),

            // // Sort Button
            // PopupMenuButton<String>(
            //   onSelected: (value) => setState(() => _sortBy = value),
            //   itemBuilder: (context) => [
            //     PopupMenuItem(value: 'date', child: Text('Sort by Date')),
            //     PopupMenuItem(value: 'amount', child: Text('Sort by Amount')),
            //     PopupMenuItem(value: 'user', child: Text('Sort by User')),
            //   ],
            //   icon: Container(
            //     padding: EdgeInsets.all(8),
            //     decoration: BoxDecoration(
            //       color: Colors.grey[100],
            //       borderRadius: BorderRadius.circular(8),
            //     ),
            //     child: Icon(Icons.sort, color: Colors.grey[600], size: 20),
            //   ),
            // ),
          ],
        ),
      ],
    );
  }

  Widget _buildListHeader() {
    return Row(
      children: [
        Text(
          'Payments (${filteredPayments.length})',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        Spacer(),
        Text(
          'Sort: ${_getSortLabel()}',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  String _getSortLabel() {
    switch (_sortBy) {
      case 'amount':
        return 'Amount';
      case 'user':
        return 'User';
      default:
        return 'Date';
    }
  }

  Widget _buildPaymentsList() {
    final displayPayments = filteredPayments;

    return displayPayments.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayPayments.length,
            itemBuilder: (context, index) {
              final payment = displayPayments[index];
              return _buildAdvancedPaymentCard(payment);
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.payment_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No payments found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                searchQuery = '';
                filter = 'All';
              });
            },
            icon: Icon(Icons.refresh, size: 16),
            label: Text('Reset Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedPaymentCard(Payment payment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showPaymentDetails(payment),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header Row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _getStatusColor(payment.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getPaymentMethodIcon(payment.paymentMethod),
                        color: _getStatusColor(payment.status),
                        size: 20,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            payment.transactionId,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            payment.orderId,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(
                              payment.status,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getStatusIcon(payment.status),
                                size: 12,
                                color: _getStatusColor(payment.status),
                              ),
                              SizedBox(width: 4),
                              Text(
                                payment.status.toUpperCase(),
                                style: TextStyle(
                                  color: _getStatusColor(payment.status),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          _formatDate(payment.paymentDate),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // User and Amount
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Customer',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            payment.userName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Amount',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '\$${payment.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _getStatusColor(payment.status),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Payment Method
                Row(
                  children: [
                    Icon(
                      _getPaymentMethodIcon(payment.paymentMethod),
                      size: 14,
                      color: Colors.grey[600],
                    ),
                    SizedBox(width: 6),
                    Text(
                      payment.paymentMethod,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'ID: ${payment.id}',
                      style: TextStyle(fontSize: 10, color: Colors.grey[400]),
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Action Buttons
                Container(height: 1, color: Colors.grey[100]),
                SizedBox(height: 12),
                Row(
                  children: [
                    _buildActionButton(
                      Icons.visibility_outlined,
                      'View',
                      Colors.blue,
                      () => _showPaymentDetails(payment),
                    ),
                    if (payment.status == 'failed')
                      _buildActionButton(
                        Icons.refresh_outlined,
                        'Retry',
                        Colors.orange,
                        () => _retryPayment(payment),
                      ),
                    if (payment.status == 'success')
                      _buildActionButton(
                        Icons.refresh_outlined,
                        'Refund',
                        Colors.blue,
                        () => _processRefund(payment),
                      ),
                    _buildActionButton(
                      Icons.receipt_outlined,
                      'Invoice',
                      Colors.green,
                      () => _generateInvoice(payment),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    Color color,
    VoidCallback onPressed,
  ) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 14, color: color),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 6),
          minimumSize: Size.zero,
        ),
      ),
    );
  }

  void _showPaymentDetails(Payment payment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PaymentDetailBottomSheet(
        payment: payment,
        onRefund: () => _processRefund(payment),
        onRetry: () => _retryPayment(payment),
      ),
    );
  }

  void _generateInvoice(Payment payment) {
    // Implement invoice generation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice for ${payment.transactionId}'),
        content: Text('Invoice generation functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Download'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Enhanced Bottom Sheet for Payment Details
class PaymentDetailBottomSheet extends StatelessWidget {
  final Payment payment;
  final VoidCallback onRefund;
  final VoidCallback onRetry;

  const PaymentDetailBottomSheet({
    Key? key,
    required this.payment,
    required this.onRefund,
    required this.onRetry,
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
          padding: const EdgeInsets.only(
            top: 15,
            bottom: 15,
            left: 8,
            right: 8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Payment Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 16),

              // Amount and Status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '\$${payment.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: _getStatusColor(payment.status),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(payment.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(payment.status),
                          size: 16,
                          color: _getStatusColor(payment.status),
                        ),
                        SizedBox(width: 6),
                        Text(
                          payment.status.toUpperCase(),
                          style: TextStyle(
                            color: _getStatusColor(payment.status),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Transaction Information
              Text(
                'Transaction Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3,
                children: [
                  _buildDetailItem(
                    'Transaction ID',
                    payment.transactionId,
                    Icons.receipt,
                  ),
                  _buildDetailItem(
                    'Order ID',
                    payment.orderId,
                    Icons.shopping_cart,
                  ),
                  _buildDetailItem(
                    'Payment Method',
                    payment.paymentMethod,
                    _getPaymentMethodIcon(payment.paymentMethod),
                  ),
                  _buildDetailItem(
                    'Date',
                    _formatDate(payment.paymentDate),
                    Icons.calendar_today,
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Customer Information
              Text(
                'Customer Information',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person, size: 16, color: Colors.grey[600]),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Customer',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            payment.userName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'User ID: ${payment.userId}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  if (payment.status == 'failed')
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onRetry,
                        icon: Icon(Icons.refresh, size: 16),
                        label: Text(
                          'RETRY PAYMENT',
                          // style: TextStyle(fontSize: 12),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  if (payment.status == 'failed') SizedBox(width: 6),
                  // if (payment.status == 'success')
                  //   Expanded(
                  //     child: OutlinedButton.icon(
                  //       onPressed: onRefund,
                  //       icon: Icon(Icons.refresh, size: 16),
                  //       label: Text('PROCESS REFUND'),
                  //       style: OutlinedButton.styleFrom(
                  //         foregroundColor: Colors.blue,
                  //         side: BorderSide(color: Colors.blue),
                  //         padding: const EdgeInsets.symmetric(vertical: 12),
                  //       ),
                  //     ),
                  //   ),
                  if (payment.status == 'success') SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _generateInvoice(context),
                      icon: Icon(Icons.receipt, size: 16),
                      label: Text('INVOICE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('CLOSE'),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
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
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'success':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'failed':
        return Icons.error;
      case 'refunded':
        return Icons.refresh;
      default:
        return Icons.payment;
    }
  }

  IconData _getPaymentMethodIcon(String method) {
    switch (method.toLowerCase()) {
      case 'credit card':
        return Icons.credit_card;
      case 'paypal':
        return Icons.payment;
      case 'bank transfer':
        return Icons.account_balance;
      case 'cash':
        return Icons.money;
      default:
        return Icons.payment;
    }
  }

  void _generateInvoice(BuildContext context) {
    // Implement invoice generation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice Generated'),
        content: Text('Invoice has been generated successfully.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
