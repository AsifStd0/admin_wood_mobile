import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/enums/product_type.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Product Management Provider for state management
class ProductManagementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Product Data
  ServiceStatsResponse? _productStats;
  String _currentStatus = 'total';
  int _currentPage = 1;
  final int _limit = 10;
  ProductType _productType = ProductType.ready;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  ServiceStatsResponse? get productStats => _productStats;
  List<ServiceModel> get products => _productStats?.services ?? [];
  ServiceCounts? get counts => _productStats?.counts;
  PaginationInfo? get pagination => _productStats?.pagination;
  String get currentStatus => _currentStatus;
  int get currentPage => _currentPage;
  ProductType get productType => _productType;

  /// Load Ready Product Stats
  Future<void> loadReadyProductStats({String? status, int? page}) async {
    _productType = ProductType.ready;
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getReadyProductStats(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _productStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load products: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load Customize Product Stats
  Future<void> loadCustomizeProductStats({String? status, int? page}) async {
    _productType = ProductType.customize;
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getCustomizeProductStats(
        status: _currentStatus,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _productStats = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load customize products: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      if (_productType == ProductType.customize) {
        await loadCustomizeProductStats(page: _currentPage + 1);
      } else {
        await loadReadyProductStats(page: _currentPage + 1);
      }
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      if (_productType == ProductType.customize) {
        await loadCustomizeProductStats(page: _currentPage - 1);
      } else {
        await loadReadyProductStats(page: _currentPage - 1);
      }
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    if (_productType == ProductType.customize) {
      await loadCustomizeProductStats(status: status, page: 1);
    } else {
      await loadReadyProductStats(status: status, page: 1);
    }
  }

  /// Refresh products
  Future<void> refresh() async {
    if (_productType == ProductType.customize) {
      await loadCustomizeProductStats();
    } else {
      await loadReadyProductStats();
    }
  }

  /// Switch product type
  Future<void> switchProductType(ProductType type) async {
    if (_productType == type) return; // Already on this type

    _productType = type;
    _currentPage = 1; // Reset to first page when switching
    _currentStatus = 'total'; // Reset status filter

    if (type == ProductType.customize) {
      await loadCustomizeProductStats();
    } else {
      await loadReadyProductStats();
    }
  }

  /// Toggle Product Active Status
  Future<bool> toggleProductStatus(String productId, bool currentStatus) async {
    try {
      log('🔄 toggleProductStatus called');
      log('   Product ID: $productId');
      log('   Current Status: $currentStatus');

      final newStatus = !currentStatus;
      log('   New Status: $newStatus');

      final success = await _dashboardService.updateService(
        productId,
        {'isActive': newStatus},
      );

      log('   API Response: $success');

      if (success) {
        log('✅ Status updated successfully, refreshing list...');
        // Refresh the product list to get updated data
        await refresh();
        log('✅ List refreshed');
        return true;
      } else {
        _errorMessage = 'Failed to update product status';
        log('❌ Failed to update product status');
        notifyListeners();
        return false;
      }
    } catch (e, stackTrace) {
      _errorMessage = 'Error updating product status: ${e.toString()}';
      log('❌ Error updating product status: $e');
      log('   Stack trace: $stackTrace');
      notifyListeners();
      return false;
    }
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
