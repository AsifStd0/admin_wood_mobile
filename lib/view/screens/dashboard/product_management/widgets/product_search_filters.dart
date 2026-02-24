import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';

class ProductSearchFilters extends StatelessWidget {
  final ProductManagementProvider provider;
  final String searchQuery;
  final String currentSort;
  final Function(String) onSearchChanged;
  final Function(String) onSortChanged;

  const ProductSearchFilters({
    super.key,
    required this.provider,
    required this.searchQuery,
    required this.currentSort,
    required this.onSearchChanged,
    required this.onSortChanged,
  });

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
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey[400], size: 20),
              ),
              Expanded(
                child: TextField(
                  onChanged: onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search products by name, category, or seller...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                  ),
                ),
              ),
              if (searchQuery.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.clear, size: 18, color: Colors.grey[400]),
                  onPressed: () => onSearchChanged(''),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Filter and Sort Row
        Row(
          children: [
            // Filter Chips
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:
                      [
                            {'label': 'All', 'status': 'total'},
                            {'label': 'Active', 'status': 'active'},
                            {'label': 'Inactive', 'status': 'inactive'},
                          ]
                          .map(
                            (item) => Container(
                              margin: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(item['label']!),
                                selected:
                                    provider.currentStatus == item['status'],
                                onSelected: (selected) {
                                  if (selected) {
                                    provider.filterByStatus(item['status']!);
                                  }
                                },
                                selectedColor: Colors.blue,
                                labelStyle: TextStyle(
                                  color:
                                      provider.currentStatus == item['status']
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
            //   onSelected: onSortChanged,
            //   itemBuilder: (context) => [
            //     const PopupMenuItem(value: 'name', child: Text('Sort by Name')),
            //     const PopupMenuItem(
            //       value: 'price',
            //       child: Text('Sort by Price'),
            //     ),
            //     const PopupMenuItem(
            //       value: 'rating',
            //       child: Text('Sort by Rating'),
            //     ),
            //     const PopupMenuItem(
            //       value: 'stock',
            //       child: Text('Sort by Stock'),
            //     ),
            //     const PopupMenuItem(
            //       value: 'date',
            //       child: Text('Sort by Date'),
            //     ),
            //   ],
            //   icon: Container(
            //     padding: const EdgeInsets.all(8),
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
}
