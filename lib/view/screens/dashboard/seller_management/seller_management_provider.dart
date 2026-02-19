import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Seller Management Provider for state management
class SellerManagementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Seller Data
  SellerStatsResponse? _sellerStats;
  String _currentStatus = 'total';
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  SellerStatsResponse? get sellerStats => _sellerStats;
  List<UserModel> get sellers => _sellerStats?.sellers ?? [];
  SellerCounts? get counts => _sellerStats?.counts;
  PaginationInfo? get pagination => _sellerStats?.pagination;
  String get currentStatus => _currentStatus;
  int get currentPage => _currentPage;

  /// Load Seller Stats
  Future<void> loadSellerStats({String? status, int? page}) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getSellerStats(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _sellerStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load sellers: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadSellerStats(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadSellerStats(page: _currentPage - 1);
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    await loadSellerStats(status: status, page: 1);
  }

  /// Refresh sellers
  Future<void> refresh() async {
    await loadSellerStats();
  }

  /// Update Seller Status (isActive and isVerified)
  Future<bool> updateSellerStatus(
    String sellerId,
    bool isActive,
    bool isVerified,
  ) async {
    try {
      log('🔄 updateSellerStatus called');
      log('   Seller ID: $sellerId');
      log('   isActive: $isActive');
      log('   isVerified: $isVerified');

      final updateData = {
        'isActive': isActive,
        'isVerified': isVerified,
      };
      log('   Update Data: $updateData');

      final success = await _dashboardService.updateUser(
        sellerId,
        updateData,
      );

      log('   API Response: $success');

      if (success) {
        log('✅ Status updated successfully, refreshing list...');
        // Refresh the seller list to get updated data
        await loadSellerStats();
        log('✅ List refreshed');
        return true;
      } else {
        _errorMessage = 'Failed to update seller status';
        log('❌ Failed to update seller status');
        notifyListeners();
        return false;
      }
    } catch (e, stackTrace) {
      _errorMessage = 'Error updating seller status: ${e.toString()}';
      log('❌ Error updating seller status: $e');
      log('   Stack trace: $stackTrace');
      notifyListeners();
      return false;
    }
  }

  /// Toggle Seller Active Status
  Future<bool> toggleSellerActive(String sellerId, bool currentStatus) async {
    // Get the seller to find current isVerified status
    final seller = sellers.firstWhere((s) => s.id == sellerId);
    return await updateSellerStatus(
      sellerId,
      !currentStatus,
      seller.isVerified,
    );
  }

  /// Toggle Seller Verified Status
  Future<bool> toggleSellerVerified(String sellerId, bool currentStatus) async {
    // Get the seller to find current isActive status
    final seller = sellers.firstWhere((s) => s.id == sellerId);
    return await updateSellerStatus(
      sellerId,
      seller.isActive,
      !currentStatus,
    );
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
