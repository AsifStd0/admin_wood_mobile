import 'package:wood_service_admin/data/models/user_model.dart';

/// Announcement Statistics
class AnnouncementStatistics {
  final int totalRecipients;
  final int delivered;
  final int read;
  final int failed;

  AnnouncementStatistics({
    required this.totalRecipients,
    required this.delivered,
    required this.read,
    required this.failed,
  });

  factory AnnouncementStatistics.fromJson(Map<String, dynamic> json) {
    return AnnouncementStatistics(
      totalRecipients: json['totalRecipients'] ?? 0,
      delivered: json['delivered'] ?? 0,
      read: json['read'] ?? 0,
      failed: json['failed'] ?? 0,
    );
  }

  double get readRate {
    if (delivered == 0) return 0.0;
    return (read / delivered) * 100;
  }
}

/// Announcement Model
class AnnouncementModel {
  final String id;
  final String title;
  final String message;
  final String type; // General, Urgent, Promotion, Update, Maintenance, Warning, Welcome, Reminder
  final String priority; // Low, Normal, High, Critical
  final List<String> recipients;
  final bool sendEmail;
  final bool sendPush;
  final String status; // draft, sent
  final DateTime? sentAt;
  final UserInfo? createdBy;
  final AnnouncementStatistics statistics;
  final List<String> readBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  AnnouncementModel({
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
    this.createdBy,
    required this.statistics,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? 'General',
      priority: json['priority'] ?? 'Normal',
      recipients: List<String>.from(json['recipients'] ?? []),
      sendEmail: json['sendEmail'] ?? false,
      sendPush: json['sendPush'] ?? false,
      status: json['status'] ?? 'draft',
      sentAt: json['sentAt'] != null
          ? DateTime.parse(json['sentAt'])
          : null,
      createdBy: json['createdBy'] != null
          ? (json['createdBy'] is Map
              ? UserInfo.fromJson(json['createdBy'])
              : null)
          : null,
      statistics: AnnouncementStatistics.fromJson(
        json['statistics'] ?? {},
      ),
      readBy: List<String>.from(json['readBy'] ?? []),
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'message': message,
      'type': type,
      'priority': priority,
      'recipients': recipients,
      'sendEmail': sendEmail,
      'sendPush': sendPush,
    };
  }
}

/// Announcement List Response
class AnnouncementListResponse {
  final bool success;
  final String message;
  final List<AnnouncementModel> announcements;
  final PaginationInfo pagination;

  AnnouncementListResponse({
    required this.success,
    required this.message,
    required this.announcements,
    required this.pagination,
  });

  factory AnnouncementListResponse.fromJson(Map<String, dynamic> json) {
    return AnnouncementListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      announcements: (json['data']?['announcements'] as List<dynamic>?)
              ?.map((e) => AnnouncementModel.fromJson(e))
              .toList() ??
          [],
      pagination: PaginationInfo.fromJson(json['data']?['pagination'] ?? {}),
    );
  }
}

/// Announcement Statistics Response
class AnnouncementStatsResponse {
  final bool success;
  final String message;
  final AnnouncementStats stats;

  AnnouncementStatsResponse({
    required this.success,
    required this.message,
    required this.stats,
  });

  factory AnnouncementStatsResponse.fromJson(Map<String, dynamic> json) {
    return AnnouncementStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      stats: AnnouncementStats.fromJson(json['data']?['stats'] ?? {}),
    );
  }
}

/// Announcement Stats
class AnnouncementStats {
  final int total;
  final int draft;
  final int sent;
  final int totalRecipients;
  final int totalDelivered;
  final int totalRead;
  final double readRate;

  AnnouncementStats({
    required this.total,
    required this.draft,
    required this.sent,
    required this.totalRecipients,
    required this.totalDelivered,
    required this.totalRead,
    required this.readRate,
  });

  factory AnnouncementStats.fromJson(Map<String, dynamic> json) {
    return AnnouncementStats(
      total: json['total'] ?? 0,
      draft: json['draft'] ?? 0,
      sent: json['sent'] ?? 0,
      totalRecipients: json['totalRecipients'] ?? 0,
      totalDelivered: json['totalDelivered'] ?? 0,
      totalRead: json['totalRead'] ?? 0,
      readRate: json['readRate'] != null
          ? double.tryParse(json['readRate'].toString()) ?? 0.0
          : 0.0,
    );
  }
}

/// User Info for CreatedBy
class UserInfo {
  final String id;
  final String name;
  final String email;

  UserInfo({
    required this.id,
    required this.name,
    required this.email,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}
