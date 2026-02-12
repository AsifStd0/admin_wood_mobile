import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

class BuyerManagementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Buyer Data
  BuyerStatsResponse? _buyerStats;
  String _currentStatus = 'total';
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  BuyerStatsResponse? get buyerStats => _buyerStats;
  List<UserModel> get buyers => _buyerStats?.buyers ?? [];
  BuyerCounts? get counts => _buyerStats?.counts;
  PaginationInfo? get pagination => _buyerStats?.pagination;
  String get currentStatus => _currentStatus;
  int get currentPage => _currentPage;

  /// Load Buyer Stats
  Future<void> loadBuyerStats({String? status, int? page}) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getBuyerStats(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _buyerStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load buyers: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadBuyerStats(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadBuyerStats(page: _currentPage - 1);
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    await loadBuyerStats(status: status, page: 1);
  }

  /// Refresh buyers
  Future<void> refresh() async {
    await loadBuyerStats();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
