import 'package:wood_service_admin/data/models/dashboard_model.dart';

/// Dashboard Statistics Models
class DashboardStatsModel {
  final UserStats users;
  final ServiceStats services;
  final OrderStats orders;
  final ReviewStats reviews;
  final RevenueStats revenue;
  final RecentActivity recentActivity;

  DashboardStatsModel({
    required this.users,
    required this.services,
    required this.orders,
    required this.reviews,
    required this.revenue,
    required this.recentActivity,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      users: UserStats.fromJson(json['users'] ?? {}),
      services: ServiceStats.fromJson(json['services'] ?? {}),
      orders: OrderStats.fromJson(json['orders'] ?? {}),
      reviews: ReviewStats.fromJson(json['reviews'] ?? {}),
      revenue: RevenueStats.fromJson(json['revenue'] ?? {}),
      recentActivity: RecentActivity.fromJson(json['recentActivity'] ?? {}),
    );
  }
}

class UserStats {
  final int total;
  final int buyers;
  final int sellers;
  final int admins;
  final int active;

  UserStats({
    required this.total,
    required this.buyers,
    required this.sellers,
    required this.admins,
    required this.active,
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      total: json['total'] ?? 0,
      // ! ***
      buyers: json['buyers'] ?? 0,
      sellers: json['sellers'] ?? 0,
      // ! ****
      admins: json['admins'] ?? 0,
      active: json['active'] ?? 0,
    );
  }
}

class ServiceStats {
  final int total;
  final int active;
  final int readyProducts;
  final int customizeProducts;
  final int inactive;

  ServiceStats({
    required this.total,
    required this.active,
    required this.readyProducts,
    required this.customizeProducts,
    required this.inactive,
  });

  factory ServiceStats.fromJson(Map<String, dynamic> json) {
    return ServiceStats(
      active: json['active'] ?? 0,
      // ! *******
      total: json['total'] ?? 0,
      readyProducts: json['readyProducts'] ?? 0,
      customizeProducts: json['customizeProducts'] ?? 0,
      // ! *******
      inactive: json['inactive'] ?? 0,
    );
  }
}

class OrderStats {
  final int total;
  final int pending;
  final int active;
  final int inProgress;
  final int completed;
  final int cancelled;

  OrderStats({
    required this.total,
    required this.pending,
    required this.active,
    required this.inProgress,
    required this.completed,
    required this.cancelled,
  });

  factory OrderStats.fromJson(Map<String, dynamic> json) {
    return OrderStats(
      total: json['total'] ?? 0,
      pending: json['pending'] ?? 0,
      active: json['active'] ?? 0,
      inProgress: json['inProgress'] ?? 0,
      completed: json['completed'] ?? 0,
      cancelled: json['cancelled'] ?? 0,
    );
  }
}

class ReviewStats {
  final int total;
  final int approved;
  final int pending;

  ReviewStats({
    required this.total,
    required this.approved,
    required this.pending,
  });

  factory ReviewStats.fromJson(Map<String, dynamic> json) {
    return ReviewStats(
      total: json['total'] ?? 0,
      approved: json['approved'] ?? 0,
      pending: json['pending'] ?? 0,
    );
  }
}

class RevenueStats {
  final double total;
  final String currency;

  RevenueStats({required this.total, required this.currency});

  factory RevenueStats.fromJson(Map<String, dynamic> json) {
    return RevenueStats(
      total: (json['total'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
    );
  }
}

class RecentActivity {
  final List<OrderModel> orders;
  final List<RecentUserModel> users;

  RecentActivity({required this.orders, required this.users});

  factory RecentActivity.fromJson(Map<String, dynamic> json) {
    return RecentActivity(
      orders:
          (json['orders'] as List<dynamic>?)
              ?.map((e) => OrderModel.fromJson(e))
              .toList() ??
          [],
      users:
          (json['users'] as List<dynamic>?)
              ?.map((e) => RecentUserModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
