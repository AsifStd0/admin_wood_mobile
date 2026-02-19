import 'package:wood_service_admin/data/models/advertisement_model.dart';

/// Advertisement UI Model (wrapper for UI display)
class Advertisement {
  final String id;
  final String serviceId;
  final String serviceTitle;
  final String? serviceShortDescription;
  final String? serviceCategory;
  final double servicePrice;
  final List<String> serviceImages;
  final String status; // "pending", "approved", "rejected"
  final int position;
  final bool isActive;
  final DateTime startDate;
  final DateTime endDate;
  final String? rejectionReason;
  final String? approvedBy;
  final String? createdByName;
  final String? createdByEmail;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isCurrentlyActive;

  Advertisement({
    required this.id,
    required this.serviceId,
    required this.serviceTitle,
    this.serviceShortDescription,
    this.serviceCategory,
    required this.servicePrice,
    required this.serviceImages,
    required this.status,
    required this.position,
    required this.isActive,
    required this.startDate,
    required this.endDate,
    this.rejectionReason,
    this.approvedBy,
    this.createdByName,
    this.createdByEmail,
    required this.createdAt,
    required this.updatedAt,
    required this.isCurrentlyActive,
  });
}

/// Extension to convert AdvertisementModel to Advertisement
extension AdvertisementModelExtension on AdvertisementModel {
  Advertisement toAdvertisement() {
    return Advertisement(
      id: id,
      serviceId: serviceId.id,
      serviceTitle: serviceId.title,
      serviceShortDescription: serviceId.shortDescription,
      serviceCategory: serviceId.category,
      servicePrice: serviceId.price,
      serviceImages: serviceId.images,
      status: status,
      position: position,
      isActive: isActive,
      startDate: startDate,
      endDate: endDate,
      rejectionReason: rejectionReason,
      approvedBy: approvedBy,
      createdByName: createdBy?.name,
      createdByEmail: createdBy?.email,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isCurrentlyActive: isCurrentlyActive,
    );
  }
}
