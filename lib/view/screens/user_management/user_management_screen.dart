import 'package:flutter/material.dart';
import 'package:wood_service_admin/data/models/admin_model.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class BuyerManagementScreen extends StatefulWidget {
  const BuyerManagementScreen({super.key});

  @override
  _BuyerManagementScreenState createState() => _BuyerManagementScreenState();
}

class _BuyerManagementScreenState extends State<BuyerManagementScreen> {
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
  bool _isLoading = false;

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

  void _toggleBlockUser(User user) async {
    setState(() => _isLoading = true);

    // Simulate API call delay
    await Future.delayed(Duration(milliseconds: 500));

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
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${user.name} has been ${user.isBlocked ? 'unblocked' : 'blocked'}',
        ),
        backgroundColor: user.isBlocked ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _viewUserDetails(User user) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UserDetailBottomSheet(
        user: user,
        onBlockToggle: () => _toggleBlockUser(user),
      ),
    );
  }

  void _editUser(User user) {
    showDialog(
      context: context,
      builder: (context) => EditUserDialog(
        user: user,
        onSave: (updatedUser) {
          setState(() {
            users = users
                .map((u) => u.id == updatedUser.id ? updatedUser : u)
                .toList();
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Buyer Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Statistics Cards
              _buildStatisticsCards(),
              const SizedBox(height: 20),

              // Search and Filters
              _buildSearchAndFilters(),
              const SizedBox(height: 20),

              // Users List Header
              _buildListHeader(),
              const SizedBox(height: 16),

              // Users List
              _buildUsersList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatisticsCards() {
    final totalUsers = users.length;
    final buyers = users.where((u) => u.type == 'Buyer').length;
    final blocked = users.where((u) => u.isBlocked).length;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildAdvancedStatCard(
          'Total Users',
          totalUsers.toString(),
          Icons.people_outline,
          Colors.blue,
          '+12% from last month',
        ),
        _buildAdvancedStatCard(
          'Buyers',
          buyers.toString(),
          Icons.person_outline,
          Colors.green,
          '${(buyers / totalUsers * 100).toStringAsFixed(1)}% of total',
        ),
        _buildAdvancedStatCard(
          'Active',
          // sellers.toString(),
          (totalUsers - blocked).toString(),
          Icons.store_mall_directory_outlined,
          Colors.orange,
          // '${( / totalUsers * 100).toStringAsFixed(1)}% of total',
          '${((totalUsers - blocked) / totalUsers * 100).toStringAsFixed(1)}% of total',
        ),
        _buildAdvancedStatCard(
          'Blocked',
          blocked.toString(),
          Icons.block_flipped,
          Colors.red,
          '${(blocked / totalUsers * 100).toStringAsFixed(1)}% of total',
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
              SizedBox(width: 20),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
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
                    hintText: 'Search users by name or email...',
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
        const SizedBox(height: 16),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Buyers', 'Sellers', 'Active', 'Blocked']
                .map(
                  (type) => Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(type),
                      selected: filter == type,
                      onSelected: (selected) => setState(() => filter = type),
                      selectedColor: Colors.blue,
                      labelStyle: TextStyle(
                        color: filter == type ? Colors.white : Colors.grey[700],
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
      ],
    );
  }

  Widget _buildListHeader() {
    return Row(
      children: [
        Text(
          'Users (${filteredUsers.length})',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        Spacer(),
        PopupMenuButton<String>(
          onSelected: (value) {
            // Handle sort options
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'name', child: Text('Sort by Name')),
            PopupMenuItem(value: 'date', child: Text('Sort by Date')),
            PopupMenuItem(value: 'type', child: Text('Sort by Type')),
          ],
          icon: Icon(Icons.sort, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildUsersList() {
    final displayUsers = filteredUsers;

    return displayUsers.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayUsers.length,
            itemBuilder: (context, index) {
              final user = displayUsers[index];
              return _buildAdvancedUserCard(user);
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.people_outline, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No users found',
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

  Widget _buildAdvancedUserCard(User user) {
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
          onTap: () => _viewUserDetails(user),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // User Info Row
                Row(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(user.avatar),
                          radius: 24,
                        ),
                        if (user.isBlocked)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.block,
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.grey[800],
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            user.email,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              _buildAdvancedStatusChip(
                                user.type,
                                user.type == 'Buyer'
                                    ? Colors.blue
                                    : Colors.green,
                              ),
                              SizedBox(width: 6),
                              _buildAdvancedStatusChip(
                                user.isBlocked ? 'Blocked' : 'Active',
                                user.isBlocked ? Colors.red : Colors.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _formatDate(user.joinDate),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'ID: ${user.id}',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Action Buttons
                Container(height: 1, color: Colors.grey[100]),
                SizedBox(height: 12),
                Row(
                  children: [
                    _buildAdvancedActionButton(
                      Icons.visibility_outlined,
                      'View',
                      Colors.blue,
                      () => _viewUserDetails(user),
                    ),
                    _buildAdvancedActionButton(
                      user.isBlocked
                          ? Icons.lock_open_outlined
                          : Icons.block_outlined,
                      user.isBlocked ? 'Unblock' : 'Block',
                      user.isBlocked ? Colors.green : Colors.red,
                      () => _toggleBlockUser(user),
                    ),
                    _buildAdvancedActionButton(
                      Icons.edit_outlined,
                      'Edit',
                      Colors.orange,
                      () => _editUser(user),
                    ),
                    _buildAdvancedActionButton(
                      Icons.email_outlined,
                      'Email',
                      Colors.purple,
                      () {},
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

  Widget _buildAdvancedStatusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedActionButton(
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _addNewUser() {
    // Implement add new user functionality
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New User'),
        content: Text('Add new user functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}

// Enhanced Bottom Sheet for User Details
class UserDetailBottomSheet extends StatelessWidget {
  final User user;
  final VoidCallback onBlockToggle;

  const UserDetailBottomSheet({
    Key? key,
    required this.user,
    required this.onBlockToggle,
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
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(user.avatar),
                          radius: 40,
                        ),
                        if (user.isBlocked)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.block,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Text(
                      user.name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      user.email,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // User Details
              _buildDetailItem('User Type', user.type, Icons.person_outline),
              _buildDetailItem(
                'Status',
                user.isBlocked ? 'Blocked' : 'Active',
                user.isBlocked ? Icons.block : Icons.check_circle,
              ),
              _buildDetailItem(
                'Join Date',
                _formatDate(user.joinDate),
                Icons.calendar_today,
              ),
              _buildDetailItem('User ID', user.id, Icons.info_outline),
              SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onBlockToggle,
                      icon: Icon(
                        user.isBlocked ? Icons.lock_open : Icons.block,
                        size: 16,
                      ),
                      label: Text(
                        user.isBlocked ? 'UNBLOCK USER' : 'BLOCK USER',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: user.isBlocked
                            ? Colors.green
                            : Colors.red,
                        side: BorderSide(
                          color: user.isBlocked ? Colors.green : Colors.red,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.message, size: 16),
                      label: Text('MESSAGE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('CLOSE'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Edit User Dialog
class EditUserDialog extends StatefulWidget {
  final User user;
  final Function(User) onSave;

  const EditUserDialog({Key? key, required this.user, required this.onSave})
    : super(key: key);

  @override
  _EditUserDialogState createState() => _EditUserDialogState();
}

class _EditUserDialogState extends State<EditUserDialog> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit User'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final updatedUser = User(
              id: widget.user.id,
              name: _nameController.text,
              email: _emailController.text,
              type: widget.user.type,
              avatar: widget.user.avatar,
              isBlocked: widget.user.isBlocked,
              joinDate: widget.user.joinDate,
            );
            widget.onSave(updatedUser);
            Navigator.pop(context);
          },
          child: Text('Save'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
