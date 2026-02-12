import 'package:flutter/material.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucment_provider.dart';

class AnnouncementSearchFilters extends StatelessWidget {
  final AnnouncementProvider provider;
  final String searchQuery;
  final Function(String) onSearchChanged;

  const AnnouncementSearchFilters({
    super.key,
    required this.provider,
    required this.searchQuery,
    required this.onSearchChanged,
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
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey, size: 20),
              ),
              Expanded(
                child: TextField(
                  onChanged: onSearchChanged,
                  decoration: const InputDecoration(
                    hintText: 'Search announcements by title or message...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
              ),
              if (searchQuery.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                  onPressed: () => onSearchChanged(''),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Filter Chips Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Status Filters
              _buildFilterChip(
                'All',
                provider.currentStatus == 'all',
                () => provider.filterByStatus('all'),
              ),
              _buildFilterChip(
                'Sent',
                provider.currentStatus == 'sent',
                () => provider.filterByStatus('sent'),
              ),
              const SizedBox(width: 8),
              // Type Filters
              _buildFilterChip(
                'Urgent',
                provider.currentType == 'Urgent',
                () => provider.filterByType('Urgent'),
              ),
              _buildFilterChip(
                'Promotion',
                provider.currentType == 'Promotion',
                () => provider.filterByType('Promotion'),
              ),
              _buildFilterChip(
                'Update',
                provider.currentType == 'Update',
                () => provider.filterByType('Update'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, bool selected, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (value) {
          // Only trigger filter if the chip is being selected (not deselected)
          // and it's not already selected
          if (value && !selected) {
            onTap();
          }
        },
        selectedColor: Colors.blue,
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.grey[700],
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
