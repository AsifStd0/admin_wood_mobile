import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/Buyer_management/buyer_management_provider.dart';

class BuyerSearchFilters extends StatefulWidget {
  final BuyerManagementProvider provider;
  final Function(String) onSearchChanged;

  const BuyerSearchFilters({
    super.key,
    required this.provider,
    required this.onSearchChanged,
  });

  @override
  State<BuyerSearchFilters> createState() => _BuyerSearchFiltersState();
}

class _BuyerSearchFiltersState extends State<BuyerSearchFilters> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {}); // Rebuild to show/hide clear button
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey, size: 20),
              ),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: widget.onSearchChanged,
                  decoration: const InputDecoration(
                    hintText: 'Search users by name or email...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
              ),
              if (_searchController.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                  onPressed: () {
                    _searchController.clear();
                    widget.onSearchChanged('');
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              {'label': 'All', 'status': 'total'},
              {'label': 'Active', 'status': 'active'},
              {'label': 'Inactive', 'status': 'inactive'},
            ]
                .map(
                  (item) => Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(item['label']!),
                      selected: widget.provider.currentStatus == item['status'],
                      onSelected: (selected) {
                        if (selected) {
                          widget.provider.filterByStatus(item['status']!);
                        }
                      },
                      selectedColor: Colors.blue,
                      labelStyle: TextStyle(
                        color: widget.provider.currentStatus == item['status']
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
      ],
    );
  }
}
