import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/dashboard_model.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Order Management Provider for state management
class OrderManagementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Order Data
  OrderStatsResponse? _orderStats;
  String _currentStatus = 'total';
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  OrderStatsResponse? get orderStats => _orderStats;
  List<OrderModel> get orders => _orderStats?.orders ?? [];
  OrderCounts? get counts => _orderStats?.counts;
  PaginationInfo? get pagination => _orderStats?.pagination;
  String get currentStatus => _currentStatus;
  int get currentPage => _currentPage;

  /// Load Order Stats
  Future<void> loadOrderStats({String? status, int? page}) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getOrderStats(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _orderStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load orders: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadOrderStats(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadOrderStats(page: _currentPage - 1);
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    await loadOrderStats(status: status, page: 1);
  }

  /// Refresh orders
  Future<void> refresh() async {
    await loadOrderStats();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
