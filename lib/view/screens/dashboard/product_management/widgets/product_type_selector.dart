import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/product_type.dart';
import 'package:wood_service_admin/view/screens/dashboard/product_management/product_management_provider.dart';

class ProductTypeSelector extends StatelessWidget {
  final ProductManagementProvider provider;

  const ProductTypeSelector({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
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
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (provider.productType != ProductType.ready) {
                  provider.switchProductType(ProductType.ready);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: provider.productType == ProductType.ready
                      ? Colors.blue
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ProductType.ready.displayName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: provider.productType == ProductType.ready
                        ? Colors.white
                        : Colors.grey[700],
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (provider.productType != ProductType.customize) {
                  provider.switchProductType(ProductType.customize);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: provider.productType == ProductType.customize
                      ? Colors.blue
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ProductType.customize.displayName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: provider.productType == ProductType.customize
                        ? Colors.white
                        : Colors.grey[700],
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
