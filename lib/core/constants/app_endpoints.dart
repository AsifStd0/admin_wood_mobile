/// API Endpoints - Centralized endpoint definitions
class AppEndpoints {
  AppEndpoints._();

  // Base URL — Wood Service Backend (e.g. stats: http://3.27.171.3/api/admin/stats)
  static const String baseUrl = 'http://3.27.171.3/api';

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // Admin Endpoints
  static const String adminProfile = '/admin/profile';
  static const String updateAdminProfile = '/admin/profile/update';

  // Product Endpoints
  static const String products = '/products';
  static const String productDetail = '/products/{id}';
  static const String approveProduct = '/products/{id}/approve';
  static const String rejectProduct = '/products/{id}/reject';
  static const String blockProduct = '/products/{id}/block';
  static const String unblockProduct = '/products/{id}/unblock';
  static const String featureProduct = '/products/{id}/feature';
  static const String unfeatureProduct = '/products/{id}/unfeature';

  // Order Endpoints
  static const String orders = '/orders';
  static const String orderDetail = '/orders/{id}';
  static const String updateOrderStatus = '/orders/{id}/status';

  // User Endpoints
  static const String users = '/users';
  static const String userDetail = '/users/{id}';
  static const String banUser = '/users/{id}/ban';
  static const String unbanUser = '/users/{id}/unban';

  // Seller Endpoints
  static const String sellers = '/sellers';
  static const String sellerDetail = '/sellers/{id}';
  static const String approveSeller = '/sellers/{id}/approve';
  static const String rejectSeller = '/sellers/{id}/reject';
  static const String sendWarning = '/sellers/{id}/warning';

  // Payment Endpoints
  static const String payments = '/payments';
  static const String paymentDetail = '/payments/{id}';
  static const String retryPayment = '/payments/{id}/retry';

  // Dashboard Endpoints
  static const String dashboardStats = '/admin/stats';
  static const String dashboardAnalytics = '/dashboard/analytics';

  // Admin Stats Endpoints
  static const String buyerStats = '/admin/stats/buyers';
  static const String sellerStats = '/admin/stats/sellers';
  static const String orderStats = '/admin/stats/orders';
  static const String readyProductStats =
      '/admin/stats/services/ready-products';
  static const String customizeProductStats =
      '/admin/stats/services/customize-products';
  static const String announcementStats = '/admin/stats/announcements';

  // Admin Orders Endpoints (New API)
  static const String adminOrders = '/admin/orders';
  static const String adminOrderDetail = '/admin/orders/{id}';

  // Admin Reviews Endpoints
  static const String adminReviews = '/admin/reviews';
  static const String adminReviewDetail = '/admin/reviews/{id}';

  // Admin Announcements Endpoints
  static const String adminAnnouncements = '/admin/announcements';
  static const String adminAnnouncementDetail = '/admin/announcements/{id}';
  static const String adminAnnouncementStatistics =
      '/admin/announcements/statistics';
  static const String adminAnnouncementSend = '/admin/announcements/{id}/send';

  // Admin User Management
  static const String adminUsers = '/admin/users';
  static const String adminUserDetail = '/admin/users/{id}';

  // Admin Services
  static const String adminServices = '/admin/services';
  static const String adminServiceDetail = '/admin/services/{id}';

  // Admin Advertisement Endpoints
  static const String adminAds = '/ads/admin';
  static const String adminAdsAll = '/ads/admin/all';
  static const String adminAdDetail = '/ads/{id}';
  static const String adminAdApprove = '/ads/{id}/approve';
  static const String adminAdReject = '/ads/{id}/reject';

  // Notification Endpoints
  static const String notifications = '/notifications';
  static const String sendNotification = '/notifications/send';
  static const String notificationHistory = '/notifications/history';

  // Settings Endpoints
  static const String settings = '/settings';
  static const String updateSettings = '/settings/update';

  // Helper method to replace path parameters
  static String replacePathParam(String endpoint, String param, String value) {
    return endpoint.replaceAll('{$param}', value);
  }
}
