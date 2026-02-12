import 'package:flutter/material.dart';

class SellerPromotionSection extends StatelessWidget {
  const SellerPromotionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final promotions = [
      {
        'seller': 'Furniture Master Co.',
        'type': 'Featured',
        'duration': '7 days left',
        'status': 'Active',
        'revenue': '\$450',
      },
      {
        'seller': 'Woodcraft Studio',
        'type': 'Top Seller',
        'duration': '3 days left',
        'status': 'Active',
        'revenue': '\$320',
      },
      {
        'seller': 'Modern Home Decor',
        'type': 'Sponsored',
        'duration': 'Expired',
        'status': 'Inactive',
        'revenue': '\$280',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Seller Promotions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(fontSize: 14, color: Colors.blue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...promotions.map((promo) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: Colors.orange[50],
                  child: const Icon(Icons.local_offer, color: Colors.orange),
                ),
                title: Text(
                  promo['seller'].toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      'Type: ${promo['type']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      promo['duration'].toString(),
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                  ],
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      promo['revenue'].toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: promo['status'] == 'Active'
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        promo['status'].toString(),
                        style: TextStyle(
                          fontSize: 10,
                          color: promo['status'] == 'Active'
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
