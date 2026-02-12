// Announcement UI Model - Wrapper for AnnouncementModel
import 'package:wood_service_admin/data/models/announcement_model.dart';

/// Announcement wrapper for UI compatibility
class Announcement {
  final String id;
  final String title;
  final String message;
  final String type;
  final String priority;
  final List<String> recipients;
  final bool sendEmail;
  final bool sendPush;
  final String status;
  final DateTime? sentAt;
  final String? createdByName;
  final String? createdByEmail;
  final AnnouncementStatistics statistics;
  final List<String> readBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.priority,
    required this.recipients,
    required this.sendEmail,
    required this.sendPush,
    required this.status,
    this.sentAt,
    this.createdByName,
    this.createdByEmail,
    required this.statistics,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
  });
}

/// Extension to convert AnnouncementModel to Announcement
extension AnnouncementModelExtension on AnnouncementModel {
  Announcement toAnnouncement() {
    return Announcement(
      id: id,
      title: title,
      message: message,
      type: type,
      priority: priority,
      recipients: recipients,
      sendEmail: sendEmail,
      sendPush: sendPush,
      status: status,
      sentAt: sentAt,
      createdByName: createdBy?.name,
      createdByEmail: createdBy?.email,
      statistics: statistics,
      readBy: readBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
