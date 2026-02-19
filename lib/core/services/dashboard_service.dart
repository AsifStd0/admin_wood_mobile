import 'dart:convert';
import 'dart:developer';

import 'package:wood_service_admin/core/constants/app_endpoints.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/api_service.dart';
import 'package:wood_service_admin/data/models/advertisement_model.dart';
import 'package:wood_service_admin/data/models/announcement_model.dart';
import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/dashboard_model_home.dart';
import 'package:wood_service_admin/data/models/review_model.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Dashboard Service for API calls
class DashboardService {
  final ApiService _apiService = locator<ApiService>();

  /// Get Dashboard Statistics
  Future<DashboardResponse> getDashboardStats() async {
    try {
      final response = await _apiService.get(AppEndpoints.dashboardStats);

      if (response.statusCode == 200) {
        return DashboardResponse.fromJson(response.data);
      } else {
        return DashboardResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load dashboard stats',
          stats: DashboardStatsModel(
            users: UserStats(
              total: 0,
              buyers: 0,
              sellers: 0,
              admins: 0,
              active: 0,
            ),
            services: ServiceStats(
              total: 0,
              active: 0,
              readyProducts: 0,
              customizeProducts: 0,
              inactive: 0,
            ),
            orders: OrderStats(
              total: 0,
              pending: 0,
              active: 0,
              inProgress: 0,
              completed: 0,
              cancelled: 0,
            ),
            reviews: ReviewStats(total: 0, approved: 0, pending: 0),
            revenue: RevenueStats(total: 0, currency: 'USD'),
            recentActivity: RecentActivity(orders: [], users: []),
          ),
        );
      }
    } catch (e) {
      log("Dashboard stats error: $e");
      return DashboardResponse(
        success: false,
        message: 'Network error. Please check your connection',
        stats: DashboardStatsModel(
          users: UserStats(
            total: 0,
            buyers: 0,
            sellers: 0,
            admins: 0,
            active: 0,
          ),
          services: ServiceStats(
            total: 0,
            active: 0,
            readyProducts: 0,
            customizeProducts: 0,
            inactive: 0,
          ),
          orders: OrderStats(
            total: 0,
            pending: 0,
            active: 0,
            inProgress: 0,
            completed: 0,
            cancelled: 0,
          ),
          reviews: ReviewStats(total: 0, approved: 0, pending: 0),
          revenue: RevenueStats(total: 0, currency: 'USD'),
          recentActivity: RecentActivity(orders: [], users: []),
        ),
      );
    }
  }

  /// Get Buyer Stats
  Future<BuyerStatsResponse> getBuyerStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.buyerStats,
        queryParameters: {'status': status, 'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return BuyerStatsResponse.fromJson(response.data);
      } else {
        return BuyerStatsResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load buyer stats',
          counts: BuyerCounts(total: 0, active: 0, inactive: 0),
          buyers: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Buyer stats error: $e");
      return BuyerStatsResponse(
        success: false,
        message: 'Network error',
        counts: BuyerCounts(total: 0, active: 0, inactive: 0),
        buyers: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Seller Stats
  Future<SellerStatsResponse> getSellerStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.sellerStats,
        queryParameters: {'status': status, 'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return SellerStatsResponse.fromJson(response.data);
      } else {
        return SellerStatsResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load seller stats',
          counts: SellerCounts(total: 0, verified: 0, unverified: 0),
          sellers: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Seller stats error: $e");
      return SellerStatsResponse(
        success: false,
        message: 'Network error',
        counts: SellerCounts(total: 0, verified: 0, unverified: 0),
        sellers: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Orders (New API)
  Future<OrderListResponse> getOrders({
    String? status,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (status != null && status != 'total' && status.isNotEmpty) {
        queryParams['status'] = status;
      }

      final response = await _apiService.get(
        AppEndpoints.adminOrders,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return OrderListResponse.fromJson(response.data);
      } else {
        return OrderListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load orders',
          orders: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Get orders error: $e");
      return OrderListResponse(
        success: false,
        message: 'Network error',
        orders: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Order By ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminOrderDetail,
        'id',
        orderId,
      );
      final response = await _apiService.get(endpoint);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return OrderModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      log("Get order by id error: $e");
      return null;
    }
  }

  /// Get Order Stats (Old API - kept for backward compatibility)
  Future<OrderStatsResponse> getOrderStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.orderStats,
        queryParameters: {'status': status, 'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return OrderStatsResponse.fromJson(response.data);
      } else {
        return OrderStatsResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load order stats',
          counts: OrderCounts(
            total: 0,
            pending: 0,
            accepted: 0,
            completed: 0,
            cancelled: 0,
          ),
          orders: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Order stats error: $e");
      return OrderStatsResponse(
        success: false,
        message: 'Network error',
        counts: OrderCounts(
          total: 0,
          pending: 0,
          accepted: 0,
          completed: 0,
          cancelled: 0,
        ),
        orders: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Ready Product Stats
  Future<ServiceStatsResponse> getReadyProductStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.readyProductStats,
        queryParameters: {'status': status, 'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return ServiceStatsResponse.fromJson(response.data);
      } else {
        return ServiceStatsResponse(
          success: false,
          message:
              response.data['message'] ?? 'Failed to load ready product stats',
          counts: ServiceCounts(total: 0, active: 0, inactive: 0),
          services: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Ready product stats error: $e");
      return ServiceStatsResponse(
        success: false,
        message: 'Network error',
        counts: ServiceCounts(total: 0, active: 0, inactive: 0),
        services: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Customize Product Stats
  Future<ServiceStatsResponse> getCustomizeProductStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.customizeProductStats,
        queryParameters: {'status': status, 'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return ServiceStatsResponse.fromJson(response.data);
      } else {
        return ServiceStatsResponse(
          success: false,
          message:
              response.data['message'] ??
              'Failed to load customize product stats',
          counts: ServiceCounts(total: 0, active: 0, inactive: 0),
          services: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Customize product stats error: $e");
      return ServiceStatsResponse(
        success: false,
        message: 'Network error',
        counts: ServiceCounts(total: 0, active: 0, inactive: 0),
        services: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get All Users
  Future<UserListResponse> getUsers({
    int page = 1,
    int limit = 10,
    String? role,
    String? status,
    String? search,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (role != null) queryParams['role'] = role;
      if (status != null) queryParams['status'] = status;
      if (search != null && search.isNotEmpty) queryParams['search'] = search;

      final response = await _apiService.get(
        AppEndpoints.adminUsers,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return UserListResponse.fromJson(response.data);
      } else {
        return UserListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load users',
          users: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Get users error: $e");
      return UserListResponse(
        success: false,
        message: 'Network error',
        users: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get User By ID
  Future<UserModel?> getUserById(String userId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminUserDetail,
        'id',
        userId,
      );
      final response = await _apiService.get(endpoint);

      if (response.statusCode == 200 && response.data['success'] == true) {
        final userData = response.data['data']?['user'];
        if (userData != null) {
          return UserModel.fromJson(userData);
        }
      }
      return null;
    } catch (e) {
      log("Get user by ID error: $e");
      return null;
    }
  }

  /// Update User
  Future<bool> updateUser(String userId, Map<String, dynamic> data) async {
    try {
      log('📡 updateUser API call');
      log('   User ID: $userId');
      log('   Data: $data');

      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminUserDetail,
        'id',
        userId,
      );
      log('   Endpoint: $endpoint');

      final response = await _apiService.put(endpoint, data: data);

      log('   Response Status: ${response.statusCode}');
      log('   Response Data: ${response.data}');

      final success =
          response.statusCode == 200 && response.data['success'] == true;
      log('   Success: $success');

      return success;
    } catch (e, stackTrace) {
      log("❌ Update user error: $e");
      log("   Stack trace: $stackTrace");
      return false;
    }
  }

  /// Delete User
  Future<bool> deleteUser(String userId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminUserDetail,
        'id',
        userId,
      );
      final response = await _apiService.delete(endpoint);
      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Delete user error: $e");
      return false;
    }
  }

  /// Get All Services
  Future<ServiceListResponse> getServices({
    int page = 1,
    int limit = 10,
    String? category,
    String? status,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (category != null) queryParams['category'] = category;
      if (status != null) queryParams['status'] = status;

      final response = await _apiService.get(
        AppEndpoints.adminServices,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return ServiceListResponse.fromJson(response.data);
      } else {
        return ServiceListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load services',
          services: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Get services error: $e");
      return ServiceListResponse(
        success: false,
        message: 'Network error',
        services: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Update Service
  Future<bool> updateService(
    String serviceId,
    Map<String, dynamic> data,
  ) async {
    try {
      log('📡 updateService API call');
      log('   Service ID: $serviceId');
      log('   Data: $data');

      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminServiceDetail,
        'id',
        serviceId,
      );
      log('   Endpoint: $endpoint');

      final response = await _apiService.put(endpoint, data: data);

      log('   Response Status: ${response.statusCode}');
      log('   Response Data: ${response.data}');

      final success =
          response.statusCode == 200 && response.data['success'] == true;
      log('   Success: $success');

      return success;
    } catch (e, stackTrace) {
      log("❌ Update service error: $e");
      log("   Stack trace: $stackTrace");
      return false;
    }
  }

  /// Delete Service
  Future<bool> deleteService(String serviceId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminServiceDetail,
        'id',
        serviceId,
      );
      final response = await _apiService.delete(endpoint);
      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Delete service error: $e");
      return false;
    }
  }

  /// Get Reviews
  Future<ReviewListResponse> getReviews({int page = 1, int limit = 10}) async {
    try {
      final response = await _apiService.get(
        AppEndpoints.adminReviews,
        queryParameters: {'page': page, 'limit': limit},
      );

      if (response.statusCode == 200) {
        return ReviewListResponse.fromJson(response.data);
      } else {
        return ReviewListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load reviews',
          reviews: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Get reviews error: $e");
      return ReviewListResponse(
        success: false,
        message: 'Network error',
        reviews: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Review By ID
  Future<ReviewModel?> getReviewById(String reviewId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminReviewDetail,
        'id',
        reviewId,
      );
      final response = await _apiService.get(endpoint);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return ReviewModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      log("Get review by id error: $e");
      return null;
    }
  }

  /// Update Review Approval Status
  Future<bool> updateReviewApproval(String reviewId, bool isApproved) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminReviewDetail,
        'id',
        reviewId,
      );
      final response = await _apiService.put(
        endpoint,
        data: {'isApproved': isApproved},
      );

      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Update review approval error: $e");
      return false;
    }
  }

  /// Get Announcement Statistics
  Future<AnnouncementStatsResponse> getAnnouncementStatistics() async {
    try {
      final response = await _apiService.get(
        AppEndpoints.adminAnnouncementStatistics,
      );

      if (response.statusCode == 200) {
        return AnnouncementStatsResponse.fromJson(response.data);
      } else {
        return AnnouncementStatsResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load statistics',
          stats: AnnouncementStats(
            total: 0,
            // draft: 0,
            sent: 0,
            totalRecipients: 0,
            totalDelivered: 0,
            totalRead: 0,
            readRate: 0.0,
          ),
        );
      }
    } catch (e) {
      log("Get announcement statistics error: $e");
      return AnnouncementStatsResponse(
        success: false,
        message: 'Network error',
        stats: AnnouncementStats(
          total: 0,
          // draft: 0,
          sent: 0,
          totalRecipients: 0,
          totalDelivered: 0,
          totalRead: 0,
          readRate: 0.0,
        ),
      );
    }
  }

  /// Get Announcements
  Future<AnnouncementListResponse> getAnnouncements({
    String? status,
    String? type,
    String? priority,
    String? search,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (status != null && status.isNotEmpty) queryParams['status'] = status;
      if (type != null && type.isNotEmpty) queryParams['type'] = type;
      if (priority != null && priority.isNotEmpty) {
        queryParams['priority'] = priority;
      }
      if (search != null && search.isNotEmpty) queryParams['search'] = search;

      final response = await _apiService.get(
        AppEndpoints.adminAnnouncements,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return AnnouncementListResponse.fromJson(response.data);
      } else {
        return AnnouncementListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load announcements',
          announcements: [],
          pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
        );
      }
    } catch (e) {
      log("Get announcements error: $e");
      return AnnouncementListResponse(
        success: false,
        message: 'Network error',
        announcements: [],
        pagination: PaginationInfo(page: 1, limit: 10, total: 0, pages: 1),
      );
    }
  }

  /// Get Announcement By ID
  Future<AnnouncementModel?> getAnnouncementById(String announcementId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAnnouncementDetail,
        'id',
        announcementId,
      );
      final response = await _apiService.get(endpoint);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AnnouncementModel.fromJson(
          response.data['data']['announcement'],
        );
      }
      return null;
    } catch (e) {
      log("Get announcement by id error: $e");
      return null;
    }
  }

  /// Create Announcement
  Future<AnnouncementModel?> createAnnouncement(
    Map<String, dynamic> announcementData,
  ) async {
    try {
      final response = await _apiService.post(
        AppEndpoints.adminAnnouncements,
        data: announcementData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data['success'] == true) {
          return AnnouncementModel.fromJson(
            response.data['data']['announcement'],
          );
        }
      }
      return null;
    } catch (e) {
      log("Create announcement error: $e");
      return null;
    }
  }

  /// Update Announcement
  Future<AnnouncementModel?> updateAnnouncement(
    String announcementId,
    Map<String, dynamic> announcementData,
  ) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAnnouncementDetail,
        'id',
        announcementId,
      );
      final response = await _apiService.put(endpoint, data: announcementData);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AnnouncementModel.fromJson(
          response.data['data']['announcement'],
        );
      }
      return null;
    } catch (e) {
      log("Update announcement error: $e");
      return null;
    }
  }

  /// Send Draft Announcement
  Future<bool> sendAnnouncement(String announcementId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAnnouncementSend,
        'id',
        announcementId,
      );
      final response = await _apiService.post(endpoint);

      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Send announcement error: $e");
      return false;
    }
  }

  /// Delete Announcement
  Future<bool> deleteAnnouncement(String announcementId) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAnnouncementDetail,
        'id',
        announcementId,
      );
      final response = await _apiService.delete(endpoint);

      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Delete announcement error: $e");
      return false;
    }
  }

  // ==================== Advertisement Methods ====================

  /// Get All Advertisements (Admin)
  Future<AdvertisementListResponse> getAdvertisements({
    int page = 1,
    int limit = 10,
    bool? isActive,
    String? status,
  }) async {
    try {
      log(
        "-----------------Get advertisements - page: $page, limit: $limit, isActive: $isActive, status: $status",
      );
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (isActive != null) {
        queryParams['isActive'] = isActive;
        log("Adding isActive filter: $isActive");
      } else {
        log("No isActive filter (showing all active statuses)");
      }
      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status;
        log("Adding status filter: $status");
      } else {
        log("No status filter (showing all statuses)");
      }

      log("Get advertisements API call - queryParams: $queryParams");

      final response = await _apiService.get(
        AppEndpoints.adminAdsAll,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return AdvertisementListResponse.fromJson(response.data);
      } else {
        return AdvertisementListResponse(
          success: false,
          message: response.data['message'] ?? 'Failed to load advertisements',
          advertisements: [],
          pagination: PaginationInfo(
            page: page,
            limit: limit,
            total: 0,
            pages: 0,
          ),
        );
      }
    } catch (e) {
      log("Get advertisements error: $e");
      return AdvertisementListResponse(
        success: false,
        message: 'Network error. Please check your connection',
        advertisements: [],
        pagination: PaginationInfo(
          page: page,
          limit: limit,
          total: 0,
          pages: 0,
        ),
      );
    }
  }

  /// Get Advertisement By ID
  Future<AdvertisementResponse?> getAdvertisementById(String id) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAdDetail,
        'id',
        id,
      );
      final response = await _apiService.get(endpoint);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AdvertisementResponse.fromJson(response.data);
      }
      return null;
    } catch (e) {
      log("Get advertisement by id error: $e");
      return null;
    }
  }

  /// Create Advertisement
  Future<AdvertisementResponse?> createAdvertisement({
    required String serviceId,
    required int position,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final data = {
        'serviceId': serviceId,
        'position': position,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
      };

      log("Creating advertisement with data: $data");

      final response = await _apiService.post(
        AppEndpoints.adminAds,
        data: data,
      );

      log("Advertisement response status: ${response.statusCode}");
      log("Advertisement response data type: ${response.data.runtimeType}");
      log("Advertisement response data: ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Handle case where response.data might be a String
        Map<String, dynamic> responseData;
        if (response.data is String) {
          // If it's a string, try to parse it as JSON
          try {
            responseData =
                jsonDecode(response.data as String) as Map<String, dynamic>;
          } catch (e) {
            log("Failed to parse response string as JSON: $e");
            return null;
          }
        } else if (response.data is Map) {
          responseData = response.data as Map<String, dynamic>;
        } else {
          log("Unexpected response data type: ${response.data.runtimeType}");
          return null;
        }

        if (responseData['success'] == true) {
          return AdvertisementResponse.fromJson(responseData);
        } else {
          log("Advertisement creation failed: ${responseData['message']}");
        }
      } else {
        log(
          "Advertisement creation failed with status: ${response.statusCode}",
        );
      }
      return null;
    } catch (e, stackTrace) {
      log("Create advertisement error: $e");
      log("Stack trace: $stackTrace");
      return null;
    }
  }

  /// Update Advertisement
  Future<AdvertisementResponse?> updateAdvertisement({
    required String id,
    int? position,
    bool? isActive,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (position != null) data['position'] = position;
      if (isActive != null) data['isActive'] = isActive;
      if (startDate != null) {
        data['startDate'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        data['endDate'] = endDate.toIso8601String();
      }

      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAdDetail,
        'id',
        id,
      );
      final response = await _apiService.put(endpoint, data: data);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AdvertisementResponse.fromJson(response.data);
      }
      return null;
    } catch (e) {
      log("Update advertisement error: $e");
      return null;
    }
  }

  /// Approve Advertisement
  Future<AdvertisementResponse?> approveAdvertisement({
    required String id,
    required int position,
  }) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAdApprove,
        'id',
        id,
      );
      final response = await _apiService.put(
        endpoint,
        data: {'position': position},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AdvertisementResponse.fromJson(response.data);
      }
      return null;
    } catch (e) {
      log("Approve advertisement error: $e");
      return null;
    }
  }

  /// Reject Advertisement
  Future<AdvertisementResponse?> rejectAdvertisement({
    required String id,
    required String reason,
  }) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAdReject,
        'id',
        id,
      );
      final response = await _apiService.put(
        endpoint,
        data: {'reason': reason},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return AdvertisementResponse.fromJson(response.data);
      }
      return null;
    } catch (e) {
      log("Reject advertisement error: $e");
      return null;
    }
  }

  /// Delete Advertisement
  Future<bool> deleteAdvertisement(String id) async {
    try {
      final endpoint = AppEndpoints.replacePathParam(
        AppEndpoints.adminAdDetail,
        'id',
        id,
      );
      final response = await _apiService.delete(endpoint);

      return response.statusCode == 200 && response.data['success'] == true;
    } catch (e) {
      log("Delete advertisement error: $e");
      return false;
    }
  }
}
