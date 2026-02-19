import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_provider.dart';

class AdvertisementSearchFilters extends StatelessWidget {
  final AdvertisementProvider provider;

  const AdvertisementSearchFilters({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Status Filters
          _buildFilterChip(
            'All',
            provider.currentStatus == null,
            () => provider.filterByStatus(null),
          ),
          _buildFilterChip(
            'Pending',
            provider.currentStatus == 'pending',
            () => provider.filterByStatus('pending'),
          ),
          _buildFilterChip(
            'Approved',
            provider.currentStatus == 'approved',
            () => provider.filterByStatus('approved'),
          ),
          _buildFilterChip(
            'Rejected',
            provider.currentStatus == 'rejected',
            () => provider.filterByStatus('rejected'),
          ),
          const SizedBox(width: 16),
          // Active Status Filters
          _buildDefaultChip(
            'Any Status',
            provider.currentIsActive == null,
            () => provider.filterByActiveStatus(null),
          ),
          _buildFilterChip(
            'Active',
            provider.currentIsActive == true,
            () => provider.filterByActiveStatus(true),
          ),
          _buildFilterChip(
            'Inactive',
            provider.currentIsActive == false,
            () => provider.filterByActiveStatus(false),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (value) {
          // Always trigger filter when chip is selected (value == true)
          // This allows re-selecting "All" to refresh the list
          if (value) {
            debugPrint(
              "Filter chip '$label' tapped, was selected: $selected, new value: $value",
            );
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

  /// Build a default/unselected style chip for "Any Status" that looks like a hint
  Widget _buildDefaultChip(String label, bool isDefault, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.filter_alt_outlined,
              size: 14,
              color: isDefault ? Colors.grey[600] : Colors.blue,
            ),
            const SizedBox(width: 4),
            Text(label),
          ],
        ),
        onPressed: onTap,
        backgroundColor: isDefault
            ? Colors.grey[100]
            : Colors.blue.withOpacity(0.1),
        side: BorderSide(
          color: isDefault ? Colors.grey[300]! : Colors.blue.withOpacity(0.3),
          width: 1,
        ),
        labelStyle: TextStyle(
          color: isDefault ? Colors.grey[600] : Colors.blue[700],
          fontSize: 12,
          fontWeight: isDefault ? FontWeight.normal : FontWeight.w500,
          fontStyle: isDefault ? FontStyle.italic : FontStyle.normal,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
