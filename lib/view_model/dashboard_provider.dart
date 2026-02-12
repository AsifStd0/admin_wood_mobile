import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/dashboard_model_home.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Dashboard Provider for state management
class DashboardProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Dashboard Data
  DashboardStatsModel? _dashboardStats;
  BuyerStatsResponse? _buyerStats;
  SellerStatsResponse? _sellerStats;
  OrderStatsResponse? _orderStats;
  ServiceStatsResponse? _readyProductStats;
  ServiceStatsResponse? _customizeProductStats;
  UserListResponse? _users;
  ServiceListResponse? _services;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  DashboardStatsModel? get dashboardStats => _dashboardStats;
  BuyerStatsResponse? get buyerStats => _buyerStats;
  SellerStatsResponse? get sellerStats => _sellerStats;
  OrderStatsResponse? get orderStats => _orderStats;
  ServiceStatsResponse? get readyProductStats => _readyProductStats;
  ServiceStatsResponse? get customizeProductStats => _customizeProductStats;
  UserListResponse? get users => _users;
  ServiceListResponse? get services => _services;

  /// Load Dashboard Statistics
  Future<void> loadDashboardStats() async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getDashboardStats();

      if (response.success) {
        _dashboardStats = response.stats;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load dashboard statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Buyer Stats
  Future<void> loadBuyerStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getBuyerStats(
        status: status,
        page: page,
        limit: limit,
      );

      if (response.success) {
        _buyerStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load buyer statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Seller Stats
  Future<void> loadSellerStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getSellerStats(
        status: status,
        page: page,
        limit: limit,
      );

      if (response.success) {
        _sellerStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load seller statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Order Stats
  Future<void> loadOrderStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getOrderStats(
        status: status,
        page: page,
        limit: limit,
      );

      if (response.success) {
        _orderStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load order statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Ready Product Stats
  Future<void> loadReadyProductStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getReadyProductStats(
        status: status,
        page: page,
        limit: limit,
      );

      if (response.success) {
        _readyProductStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load ready product statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Customize Product Stats
  Future<void> loadCustomizeProductStats({
    String status = 'total',
    int page = 1,
    int limit = 10,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getCustomizeProductStats(
        status: status,
        page: page,
        limit: limit,
      );

      if (response.success) {
        _customizeProductStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load customize product statistics';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Users
  Future<void> loadUsers({
    int page = 1,
    int limit = 10,
    String? role,
    String? status,
    String? search,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getUsers(
        page: page,
        limit: limit,
        role: role,
        status: status,
        search: search,
      );

      if (response.success) {
        _users = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load users';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Services
  Future<void> loadServices({
    int page = 1,
    int limit = 10,
    String? category,
    String? status,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.getServices(
        page: page,
        limit: limit,
        category: category,
        status: status,
      );

      if (response.success) {
        _services = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load services';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Refresh dashboard
  Future<void> refresh() async {
    await loadDashboardStats();
  }
}
