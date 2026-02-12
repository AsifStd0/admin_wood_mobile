/// Product Type Enum
enum ProductType {
  ready('Ready Product'),
  customize('Customize Product');

  final String value;

  const ProductType(this.value);

  /// Get ProductType from string value
  static ProductType fromString(String value) {
    return ProductType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => ProductType.ready,
    );
  }

  /// Get display name
  String get displayName {
    switch (this) {
      case ProductType.ready:
        return 'Ready Products';
      case ProductType.customize:
        return 'Customize Products';
    }
  }

  /// Get API value for filtering
  String get apiValue {
    switch (this) {
      case ProductType.ready:
        return 'ready';
      case ProductType.customize:
        return 'customize';
    }
  }
}
