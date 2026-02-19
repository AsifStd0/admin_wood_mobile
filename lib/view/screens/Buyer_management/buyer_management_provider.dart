import 'dart:developer';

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

  /// Update Buyer Status (isActive and isVerified)
  Future<bool> updateBuyerStatus(
    String buyerId,
    bool isActive,
    bool isVerified,
  ) async {
    try {
      log('🔄 updateBuyerStatus called');
      log('   Buyer ID: $buyerId');
      log('   isActive: $isActive');
      log('   isVerified: $isVerified');

      final updateData = {
        'isActive': isActive,
        'isVerified': isVerified,
      };
      log('   Update Data: $updateData');

      final success = await _dashboardService.updateUser(
        buyerId,
        updateData,
      );

      log('   API Response: $success');

      if (success) {
        log('✅ Status updated successfully, refreshing list...');
        // Refresh the buyer list to get updated data
        await loadBuyerStats();
        log('✅ List refreshed');
        return true;
      } else {
        _errorMessage = 'Failed to update buyer status';
        log('❌ Failed to update buyer status');
        notifyListeners();
        return false;
      }
    } catch (e, stackTrace) {
      _errorMessage = 'Error updating buyer status: ${e.toString()}';
      log('❌ Error updating buyer status: $e');
      log('   Stack trace: $stackTrace');
      notifyListeners();
      return false;
    }
  }

  /// Toggle Buyer Active Status
  Future<bool> toggleBuyerActive(String buyerId, bool currentStatus) async {
    // Get the buyer to find current isVerified status
    final buyer = buyers.firstWhere((b) => b.id == buyerId);
    return await updateBuyerStatus(
      buyerId,
      !currentStatus,
      buyer.isVerified,
    );
  }

  /// Toggle Buyer Verified Status
  Future<bool> toggleBuyerVerified(String buyerId, bool currentStatus) async {
    // Get the buyer to find current isActive status
    final buyer = buyers.firstWhere((b) => b.id == buyerId);
    return await updateBuyerStatus(
      buyerId,
      buyer.isActive,
      !currentStatus,
    );
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
