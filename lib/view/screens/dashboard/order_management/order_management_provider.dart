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
  OrderListResponse? _orderList;
  String? _currentStatus; // null means 'all' (no filter)
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  OrderListResponse? get orderList => _orderList;
  List<OrderModel> get orders => _orderList?.orders ?? [];
  PaginationInfo? get pagination => _orderList?.pagination;
  String get currentStatus => _currentStatus ?? 'total';
  int get currentPage => _currentPage;

  /// Calculate counts from orders list (current page only)
  /// Note: This calculates from the current page's orders
  /// For accurate counts, you may need to fetch all orders or use a separate stats API
  OrderCounts get counts {
    final allOrders = orders;
    return OrderCounts(
      total: allOrders.length,
      pending: allOrders.where((o) => o.status == 'pending').length,
      accepted: allOrders.where((o) => o.status == 'accepted').length,
      completed: allOrders.where((o) => o.status == 'completed').length,
      cancelled: allOrders
          .where((o) => o.status == 'cancelled' || o.status == 'rejected')
          .length,
    );
  }

  /// Load Orders (New API)
  Future<void> loadOrders({String? status, int? page}) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) {
      // Handle 'total' status - means no filter (get all orders)
      if (status == 'total') {
        _currentStatus = null;
      } else {
        _currentStatus = status;
      }
    }
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getOrders(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _orderList = response;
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

  /// Load Order Stats (Old method - kept for backward compatibility)
  @Deprecated('Use loadOrders instead')
  Future<void> loadOrderStats({String? status, int? page}) async {
    await loadOrders(status: status, page: page);
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadOrders(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadOrders(page: _currentPage - 1);
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    if (_currentStatus == status && status == 'total') return;
    if (_currentStatus == status && status != 'total') return;

    await loadOrders(status: status, page: 1);
  }

  /// Refresh orders
  Future<void> refresh() async {
    await loadOrders();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
