import 'package:flutter/material.dart';

class DashboardHomeScreen extends StatefulWidget {
  const DashboardHomeScreen({super.key});

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
  // Sample data
  final Map<String, dynamic> _stats = {
    'totalRevenue': 45670,
    'activeSellers': 156,
    'totalBuyers': 892,
    'totalOrders': 1234,
    'totalProducts': 2345,
    'pendingOrders': 89,
    'pendingSellers': 24,
    'customProducts': 45,
    'readyProducts': 210,
  };

  final List<Map<String, dynamic>> _topProducts = [
    {
      'name': 'Wooden Dining Table',
      'type': 'Ready',
      'category': 'Tables',
      'stock': 15,
      'price': 2500,
      'status': 'Active',
      'location': 'Internal',
    },
    {
      'name': 'Modern Custom Sofa',
      'type': 'Custom',
      'category': 'Sofa',
      'stock': 'Custom',
      'price': 'From 8,000',
      'status': 'Active',
      'location': 'Internal',
      'isAd': true,
    },
    {
      'name': 'Outdoor Pergola',
      'type': 'Ready',
      'category': 'Outdoor',
      'stock': 0,
      'price': 12000,
      'status': 'Out of Stock',
      'location': 'External',
    },
    {
      'name': 'Kitchen Cabinet Set',
      'type': 'Ready',
      'category': 'Kitchen',
      'stock': 8,
      'price': 4500,
      'status': 'Active',
      'location': 'Internal',
    },
  ];

  final List<String> _statuses = [
    'All',
    'Active',
    'Pending',
    'Draft',
    'Cancelled',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text('Dashboard Home'),
        automaticallyImplyLeading: false,
      ),
      body: CustomScrollView(
        slivers: [
          // Dashboard Content
          SliverList(
            delegate: SliverChildListDelegate([
              // Welcome Section
              _buildWelcomeSection(),

              // Quick Stats Grid
              _buildStatsOverview(),
              const SizedBox(height: 24),

              // Product Type Summary
              _buildProductTypeSection(),
              const SizedBox(height: 24),

              // Products Table Header
              _buildProductsHeader(),
              const SizedBox(height: 6),

              // Category & Status Filters
              _buildFilterSection(),
              const SizedBox(height: 16),

              // Products Table
              _buildProductsTable(),

              const SizedBox(height: 80), // Bottom padding
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    final hour = DateTime.now().hour;
    String greeting = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildStatMiniCard(
                title: 'Total Revenue',
                value: '\$${_stats['totalRevenue'].toStringAsFixed(2)}',
                color: Colors.green,
              ),
              const SizedBox(width: 8),
              _buildStatMiniCard(
                title: 'Active Orders',
                value: _stats['totalOrders'].toString(),
                color: Colors.orange,
              ),
              const SizedBox(width: 8),
              _buildStatMiniCard(
                title: 'Pending',
                value: '${_stats['pendingOrders']} orders',
                color: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatMiniCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.1,
        children: [
          _buildStatCard(
            title: 'Total Sellers',
            value: _stats['activeSellers'].toString(),
            subtitle: '${_stats['pendingSellers']} pending',
            color: Colors.blue,
            icon: Icons.store_rounded,
            trend: '+12 this month',
          ),
          _buildStatCard(
            title: 'Total Buyers',
            value: _stats['totalBuyers'].toString(),
            subtitle: 'Marketplace users',
            color: Colors.purple,
            icon: Icons.people_rounded,
            trend: '+45 this week',
          ),
          _buildStatCard(
            title: 'Total Products',
            value: _stats['totalProducts'].toString(),
            subtitle: 'Listed items',
            color: Colors.green,
            icon: Icons.inventory_2_rounded,
            trend: '+23 new',
          ),
          _buildStatCard(
            title: 'Custom Orders',
            value: _stats['customProducts'].toString(),
            subtitle: 'Special requests',
            color: Colors.orange,
            icon: Icons.design_services_rounded,
            trend: '+8 pending',
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required IconData icon,
    required String trend,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    trend,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductTypeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Product Types',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildProductTypeCard(
                  title: 'Ready Products',
                  count: _stats['readyProducts'],
                  color: Colors.blue,
                  percentage: 85,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildProductTypeCard(
                  title: 'Custom Products',
                  count: _stats['customProducts'],
                  color: Colors.orange,
                  percentage: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductTypeCard({
    required String title,
    required int count,
    required Color color,
    required int percentage,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  title == 'Ready Products'
                      ? Icons.inventory_2_rounded
                      : Icons.design_services_rounded,
                  color: color,
                  size: 20,
                ),
              ),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Products Overview',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: _statuses.length,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final status = _statuses[index];
            bool isSelected = status == 'All'; // Or use your selection logic

            return FilterChip(
              label: Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.blue : Colors.grey[700],
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                // Handle status filter selection
                setState(() {
                  // Update selection logic here
                });
              },
              backgroundColor: isSelected ? Colors.blue[50] : Colors.grey[50],
              selectedColor: Colors.blue[50],
              labelStyle: TextStyle(
                color: isSelected ? Colors.blue : Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: isSelected ? Colors.blue : Colors.grey[300]!,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Table Rows with Horizontal Scrolling
  _buildProductsTable() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey[100]!),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: MediaQuery.of(context).size.width - 32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Table Header - Fixed Width
                Container(
                  width: 1000, // Fixed width for all columns
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[200]!),
                    ),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(
                        width: 250,
                        child: Text(
                          'Product',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          'Type',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          'Category',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          'Stock',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 120,
                        child: Text(
                          'Price',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          'Status',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: Text(
                          'Actions',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Table Rows - Fixed Width
                ..._topProducts.map((product) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.grey[100]!),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 250,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['name'],
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                product['location'],
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: product['type'] == 'Custom'
                                  ? Colors.orange[50]
                                  : Colors.blue[50],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              product['type'],
                              style: TextStyle(
                                fontSize: 11,
                                color: product['type'] == 'Custom'
                                    ? Colors.orange[600]
                                    : Colors.blue[600],
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: Text(
                            product['category'],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: product['stock'] == 'Custom'
                              ? Text(
                                  'Custom',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.orange[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              : Row(
                                  children: [
                                    Icon(
                                      product['stock'] == 0
                                          ? Icons.cancel_outlined
                                          : Icons.check_circle_outline,
                                      size: 14,
                                      color: product['stock'] == 0
                                          ? Colors.red
                                          : Colors.green,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      product['stock'].toString(),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: product['stock'] == 0
                                            ? Colors.red
                                            : Colors.green,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                        SizedBox(
                          width: 120,
                          child: Text(
                            product['price'] is String
                                ? product['price']
                                : '\$${product['price']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: product['status'] == 'Active'
                                      ? Colors.green
                                      : product['status'] == 'Out of Stock'
                                      ? Colors.red
                                      : Colors.orange,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  product['status'],
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: product['status'] == 'Active'
                                        ? Colors.green
                                        : product['status'] == 'Out of Stock'
                                        ? Colors.red
                                        : Colors.orange,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (product['isAd'] == true) ...[
                                const SizedBox(width: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue[50],
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                      color: Colors.blue[100]!,
                                    ),
                                  ),
                                  child: const Text(
                                    'AD',
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.remove_red_eye_outlined,
                                  size: 18,
                                ),
                                color: Colors.blue,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.edit_outlined, size: 18),
                                color: Colors.green,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                              if (product['stock'] == 0) ...[
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.inventory_outlined,
                                    size: 18,
                                  ),
                                  color: Colors.orange,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                              if (product['type'] == 'Ready' &&
                                  product['stock'] > 0) ...[
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.rocket_launch_outlined,
                                    size: 18,
                                  ),
                                  color: Colors.purple,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                // Table Footer - Fixed Width
                Container(
                  width: 1000,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey[200]!)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Showing 1 to ${_topProducts.length} of 189 products',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.chevron_left_rounded),
                            color: Colors.grey[600],
                            iconSize: 20,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.chevron_right_rounded),
                            color: Colors.blue,
                            iconSize: 20,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
