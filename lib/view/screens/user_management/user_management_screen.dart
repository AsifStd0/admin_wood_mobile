import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class UserManagementScreen extends StatefulWidget {
  @override
  _UserManagementScreenState createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  List<User> users = [
    User(
      id: '1',
      name: 'John Smith',
      email: 'john.smith@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 1, 15),
    ),
    User(
      id: '2',
      name: 'Sarah Johnson',
      email: 'sarah.j@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 20),
    ),
    User(
      id: '3',
      name: 'Mike Wilson',
      email: 'mike.wilson@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      isBlocked: true,
      joinDate: DateTime(2024, 1, 10),
    ),
    User(
      id: '4',
      name: 'Emma Davis',
      email: 'emma.davis@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 3, 5),
    ),
    User(
      id: '5',
      name: 'Robert Brown',
      email: 'robert.b@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 28),
    ),
    User(
      id: '6',
      name: 'Lisa Anderson',
      email: 'lisa.anderson@example.com',
      type: 'Seller',
      avatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 1, 30),
    ),
    User(
      id: '7',
      name: 'David Miller',
      email: 'david.m@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1507591064344-4c6ce005b128?w=150',
      isBlocked: true,
      joinDate: DateTime(2024, 3, 12),
    ),
    User(
      id: '8',
      name: 'Jennifer Taylor',
      email: 'jennifer.t@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 15),
    ),
    User(
      id: '9',
      name: 'Christopher Lee',
      email: 'chris.lee@example.com',
      type: 'Buyer',
      avatar:
          'https://images.unsplash.com/photo-1519244703995-f4e0f30006d5?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 3, 1),
    ),
    User(
      id: '10',
      name: 'Amanda White',
      email: 'amanda.white@example.com',
      type: 'Seller',
      avatar:
          'https://images.unsplash.com/photo-1534751516642-a1af1ef26a56?w=150',
      isBlocked: false,
      joinDate: DateTime(2024, 2, 22),
    ),
  ];

  String filter = 'All';
  String searchQuery = '';

  List<User> get filteredUsers {
    var filtered = users;

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (user) =>
                user.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                user.email.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    // Apply type filter
    if (filter == 'Buyers') {
      filtered = filtered.where((user) => user.type == 'Buyer').toList();
    } else if (filter == 'Sellers') {
      filtered = filtered.where((user) => user.type == 'Seller').toList();
    } else if (filter == 'Active') {
      filtered = filtered.where((user) => !user.isBlocked).toList();
    } else if (filter == 'Blocked') {
      filtered = filtered.where((user) => user.isBlocked).toList();
    }

    return filtered;
  }

  void _toggleBlockUser(User user) {
    setState(() {
      users = users.map((u) {
        if (u.id == user.id) {
          return User(
            id: u.id,
            name: u.name,
            email: u.email,
            type: u.type,
            avatar: u.avatar,
            isBlocked: !u.isBlocked,
            joinDate: u.joinDate,
          );
        }
        return u;
      }).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${user.name} ${user.isBlocked ? 'unblocked' : 'blocked'}',
        ),
        backgroundColor: user.isBlocked ? Colors.green : Colors.red,
      ),
    );
  }

  void _viewUserDetails(User user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('User Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar),
                  radius: 40,
                ),
              ),
              SizedBox(height: 16),
              _buildDetailRow('Name', user.name),
              _buildDetailRow('Email', user.email),
              _buildDetailRow('User Type', user.type),
              _buildDetailRow('Status', user.isBlocked ? 'Blocked' : 'Active'),
              _buildDetailRow('Join Date', _formatDate(user.joinDate)),
              _buildDetailRow('User ID', user.id),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          TextButton(
            onPressed: () {
              _toggleBlockUser(user);
              Navigator.pop(context);
            },
            child: Text(user.isBlocked ? 'Unblock User' : 'Block User'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'User Management'),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Statistics Cards
              _buildStatisticsCards(),
              SizedBox(height: 16),

              // Search and Filters
              _buildSearchAndFilters(),
              SizedBox(height: 16),

              // Users List
              Expanded(child: _buildUsersList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatisticsCards() {
    final totalUsers = users.length;
    final buyers = users.where((u) => u.type == 'Buyer').length;
    final sellers = users.where((u) => u.type == 'Seller').length;
    final blocked = users.where((u) => u.isBlocked).length;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard(
            'Total Users',
            totalUsers.toString(),
            Icons.people,
            Colors.blue,
          ),
          SizedBox(width: 12),
          _buildStatCard(
            'Buyers',
            buyers.toString(),
            Icons.person,
            Colors.green,
          ),
          SizedBox(width: 12),
          _buildStatCard(
            'Sellers',
            sellers.toString(),
            Icons.store,
            Colors.orange,
          ),
          SizedBox(width: 12),
          _buildStatCard(
            'Blocked',
            blocked.toString(),
            Icons.block,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Column(
      children: [
        // Search
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search users...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Buyers', 'Sellers', 'Active', 'Blocked']
                .map(
                  (type) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(type),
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

  Widget _buildUsersList() {
    final displayUsers = filteredUsers;

    return displayUsers.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 60, color: Colors.grey[300]),
                SizedBox(height: 16),
                Text(
                  'No users found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Text(
                  'Try adjusting your search or filters',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
          )
        : ListView.builder(
            itemCount: displayUsers.length,
            itemBuilder: (context, index) {
              final user = displayUsers[index];
              return _buildUserCard(user);
            },
          );
  }

  Widget _buildUserCard(User user) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Row
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar),
                  radius: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        user.email,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            // User Details
            Row(
              children: [
                _buildStatusChip(
                  user.type,
                  user.type == 'Buyer' ? Colors.blue : Colors.green,
                ),
                SizedBox(width: 8),
                _buildStatusChip(
                  user.isBlocked ? 'Blocked' : 'Active',
                  user.isBlocked ? Colors.red : Colors.green,
                ),
                Spacer(),
                Text(
                  _formatDate(user.joinDate),
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  Icons.visibility,
                  'View',
                  Colors.blue,
                  () => _viewUserDetails(user),
                ),
                _buildActionButton(
                  user.isBlocked ? Icons.lock_open : Icons.block,
                  user.isBlocked ? 'Unblock' : 'Block',
                  user.isBlocked ? Colors.green : Colors.red,
                  () => _toggleBlockUser(user),
                ),
                _buildActionButton(Icons.edit, 'Edit', Colors.orange, () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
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
        icon: Icon(icon, size: 16, color: color),
        label: Text(label, style: TextStyle(fontSize: 12, color: color)),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }
}
