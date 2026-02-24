import 'package:flutter/material.dart';

// class ProductTypeSection extends StatelessWidget {
//   final Map<String, dynamic> stats;

//   const ProductTypeSection({super.key, required this.stats});

//   @override
//   Widget build(BuildContext context) {
//     final readyProducts = stats['readyProducts'] as int;
//     final customProducts = stats['customProducts'] as int;
//     final total = readyProducts + customProducts;
//     final readyPercentage = total > 0
//         ? ((readyProducts / total) * 100).round()
//         : 0;
//     final customPercentage = total > 0
//         ? ((customProducts / total) * 100).round()
//         : 0;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Product Types',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Expanded(
//                 child: _ProductTypeCard(
//                   title: 'Ready Products',
//                   count: readyProducts,
//                   color: Colors.blue,
//                   percentage: readyPercentage,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _ProductTypeCard(
//                   title: 'Custom Products',
//                   count: customProducts,
//                   color: Colors.orange,
//                   percentage: customPercentage,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

class _ProductTypeCard extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  final int percentage;

  const _ProductTypeCard({
    required this.title,
    required this.count,
    required this.color,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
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
                  size: 17,
                ),
              ),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 17,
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
}
