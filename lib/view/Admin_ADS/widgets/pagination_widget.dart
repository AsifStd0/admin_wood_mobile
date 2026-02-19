import 'package:flutter/material.dart';
import 'package:wood_service_admin/view/Admin_ADS/advertisement_provider.dart';

class AdvertisementPaginationWidget extends StatelessWidget {
  final AdvertisementProvider provider;

  const AdvertisementPaginationWidget({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final pagination = provider.pagination;

    if (pagination == null || pagination.pages <= 1) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: provider.currentPage > 1
                ? () => provider.previousPage()
                : null,
          ),
          Text(
            'Page ${pagination.page} of ${pagination.pages}',
            style: const TextStyle(fontSize: 14),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: provider.currentPage < pagination.pages
                ? () => provider.nextPage()
                : null,
          ),
        ],
      ),
    );
  }
}
