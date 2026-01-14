// Add to your models file
class Seller {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String businessName;
  final String businessAddress;
  final String taxId;
  final List<String> documents; // URLs to verification documents
  final String status; // 'pending', 'approved', 'rejected', 'suspended'
  final DateTime registrationDate;
  final int warningCount;
  final double rating;
  final int totalOrders;
  final double totalRevenue;

  Seller({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.businessName,
    required this.businessAddress,
    required this.taxId,
    required this.documents,
    required this.status,
    required this.registrationDate,
    this.warningCount = 0,
    this.rating = 0.0,
    this.totalOrders = 0,
    this.totalRevenue = 0.0,
  });
}

class Warning {
  final String id;
  final String sellerId;
  final String reason;
  final DateTime date;
  final String issuedBy;
  final String severity; // 'low', 'medium', 'high'

  Warning({
    required this.id,
    required this.sellerId,
    required this.reason,
    required this.date,
    required this.issuedBy,
    required this.severity,
  });
}
