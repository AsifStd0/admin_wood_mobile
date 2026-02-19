import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/advertisement_model.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// New Ads Provider for managing products and advertisements
class NewAdsProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _productsLoadingState = LoadingState.initial;
  LoadingState _adsLoadingState = LoadingState.initial;
  String? _errorMessage;

  // Products Data
  List<ServiceModel> _products = [];
  int _productsPage = 1;
  final int _productsLimit = 20;
  PaginationInfo? _productsPagination;

  // Advertisements Data
  AdvertisementListResponse? _advertisementList;
  bool? _currentIsActive;
  String? _currentStatus;
  int _adsPage = 1;
  final int _adsLimit = 10;

  // Getters
  LoadingState get productsLoadingState => _productsLoadingState;
  LoadingState get adsLoadingState => _adsLoadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoadingProducts => _productsLoadingState == LoadingState.loading;
  bool get isLoadingAds => _adsLoadingState == LoadingState.loading;

  List<ServiceModel> get products => _products;
  PaginationInfo? get productsPagination => _productsPagination;

  AdvertisementListResponse? get advertisementList => _advertisementList;
  List<AdvertisementModel> get advertisements =>
      _advertisementList?.advertisements ?? [];
  PaginationInfo? get adsPagination => _advertisementList?.pagination;
  bool? get currentIsActive => _currentIsActive;
  String? get currentStatus => _currentStatus;
  int get adsPage => _adsPage;

  /// Load Products
  Future<void> loadProducts({int? page, bool append = false}) async {
    log("------- aaaaaaaaaa  4444 Load products - page: $_productsPage");
    _productsLoadingState = LoadingState.loading;
    _errorMessage = null;
    if (page != null) _productsPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getServices(
        page: _productsPage,
        limit: _productsLimit,
      );

      if (response.success) {
        if (append) {
          _products.addAll(response.services);
        } else {
          _products = response.services;
        }
        _productsPagination = response.pagination;
        _productsLoadingState = LoadingState.success;
        log("Products loaded: ${response.services.length} items");
      } else {
        _errorMessage = response.message;
        _productsLoadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load products: ${e.toString()}';
      _productsLoadingState = LoadingState.error;
      log("Load products error: $e");
    } finally {
      notifyListeners();
    }
  }

  /// Load Advertisements
  Future<void> loadAdvertisements({
    bool? isActive,
    String? status,
    int? page,
    bool updateIsActive = false, // Flag to indicate isActive should be updated
    bool updateStatus = false, // Flag to indicate status should be updated
  }) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;

    log(
      "loadAdvertisements called - isActive param: $isActive, status param: $status, page param: $page",
    );
    log("updateIsActive: $updateIsActive, updateStatus: $updateStatus");
    log(
      "BEFORE state update - _currentIsActive: $_currentIsActive, _currentStatus: $_currentStatus",
    );

    // Handle isActive filter - only update if flag is set
    if (updateIsActive) {
      _currentIsActive = isActive; // Can be null, true, or false
      log("Updating _currentIsActive to: $isActive");
    }

    // Handle status filter - only update if flag is set
    if (updateStatus) {
      if (status != null && status == 'all') {
        _currentStatus = null;
        log("Setting _currentStatus to null (All - from 'all' string)");
      } else {
        // status can be null (for "All"), 'pending', 'approved', 'rejected'
        _currentStatus = status;
        log("Setting _currentStatus to: $status (null means 'All')");
      }
    }

    if (page != null) {
      _adsPage = page;
      log("Setting _adsPage to: $page");
    }

    log("------- 1111 Current status: $_currentStatus");
    log("------- 2222Current isActive: $_currentIsActive");
    log("------- 3333Current page: $_adsPage");

    notifyListeners();

    try {
      // Use the updated state values for API call
      final apiIsActive = _currentIsActive;
      final apiStatus =
          _currentStatus; // null means "All", don't filter by status

      log(
        "Making API call - page: $_adsPage, isActive: $apiIsActive, status: $apiStatus",
      );
      if (apiStatus == null) {
        log("Status is null - will show ALL statuses (no status filter)");
      }
      if (apiIsActive == null) {
        log(
          "isActive is null - will show ALL active statuses (no isActive filter)",
        );
      }
      log("Get advertisements API call - queryParams: ");
      log(
        "-----------------Get advertisements - page: $_adsPage, limit: $_adsLimit, isActive: $apiIsActive, status: $apiStatus",
      );

      final response = await _dashboardService.getAdvertisements(
        page: _adsPage,
        limit: _adsLimit,
        isActive: apiIsActive,
        status: apiStatus,
      );

      if (response.success) {
        _advertisementList = response;
        _adsLoadingState = LoadingState.success;
        log("Advertisements loaded: ${response.advertisements.length} items");
      } else {
        _errorMessage = response.message;
        _adsLoadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load advertisements: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Load advertisements error: $e");
    } finally {
      notifyListeners();
    }
  }

  /// Create Advertisement
  Future<bool> createAdvertisement({
    required String serviceId,
    required int position,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      log(
        "Creating advertisement for service: $serviceId position: $position startDate: $startDate endDate: $endDate",
      );
      final response = await _dashboardService.createAdvertisement(
        serviceId: serviceId,
        position: position,
        startDate: startDate,
        endDate: endDate,
      );

      if (response != null && response.success) {
        _adsLoadingState = LoadingState.success;
        // Refresh with current filters
        await loadAdvertisements(
          status: _currentStatus,
          isActive: _currentIsActive,
          updateIsActive: false,
          updateStatus: false,
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to create advertisement';
        _adsLoadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to create advertisement: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Create advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Update Advertisement
  Future<bool> updateAdvertisement({
    required String id,
    int? position,
    bool? isActive,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.updateAdvertisement(
        id: id,
        position: position,
        isActive: isActive,
        startDate: startDate,
        endDate: endDate,
      );

      if (response != null && response.success) {
        _adsLoadingState = LoadingState.success;
        // Refresh with current filters
        await loadAdvertisements(
          status: _currentStatus,
          isActive: _currentIsActive,
          updateIsActive: false,
          updateStatus: false,
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to update advertisement';
        _adsLoadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to update advertisement: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Update advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Approve Advertisement
  Future<bool> approveAdvertisement({
    required String id,
    required int position,
  }) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.approveAdvertisement(
        id: id,
        position: position,
      );

      if (response != null && response.success) {
        _adsLoadingState = LoadingState.success;
        // Refresh with current filters
        await loadAdvertisements(
          status: _currentStatus,
          isActive: _currentIsActive,
          updateIsActive: false,
          updateStatus: false,
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to approve advertisement';
        _adsLoadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to approve advertisement: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Approve advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Reject Advertisement
  Future<bool> rejectAdvertisement({
    required String id,
    required String reason,
  }) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.rejectAdvertisement(
        id: id,
        reason: reason,
      );

      if (response != null && response.success) {
        _adsLoadingState = LoadingState.success;
        // After reject, refresh with current status filter but reset isActive to show all
        // This ensures rejected items (which have isActive=false) are visible
        await loadAdvertisements(
          status: _currentStatus,
          isActive: null, // Reset to show all active statuses
          updateIsActive: true, // Update isActive to null
          updateStatus: false, // Don't update status
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to reject advertisement';
        _adsLoadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to reject advertisement: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Reject advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Delete Advertisement
  Future<bool> deleteAdvertisement(String id) async {
    _adsLoadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _dashboardService.deleteAdvertisement(id);

      if (success) {
        _adsLoadingState = LoadingState.success;
        // Refresh with current filters
        await loadAdvertisements(
          status: _currentStatus,
          isActive: _currentIsActive,
          updateIsActive: false,
          updateStatus: false,
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to delete advertisement';
        _adsLoadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to delete advertisement: ${e.toString()}';
      _adsLoadingState = LoadingState.error;
      log("Delete advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Filter Ads by Active Status
  Future<void> filterAdsByActiveStatus(bool? isActive) async {
    log("filterAdsByActiveStatus called with: $isActive");
    log(
      "Current state before filter - _currentIsActive: $_currentIsActive, _currentStatus: $_currentStatus",
    );
    // Always reload when switching filters, even if going back to "Any Status" (null)
    // Reset page to 1 when filtering
    // Preserve the current status filter when changing isActive filter
    await loadAdvertisements(
      isActive: isActive,
      status: _currentStatus, // Preserve current status filter
      page: 1,
      updateIsActive: true, // Explicitly update isActive
      updateStatus: false, // Don't update status
    );
  }

  /// Filter Ads by Status
  Future<void> filterAdsByStatus(String? status) async {
    log("filterAdsByStatus called with: $status");
    log(
      "Current state before filter - _currentStatus: $_currentStatus, _currentIsActive: $_currentIsActive",
    );
    // Always reload when switching filters, even if going back to "All" (null)
    // Reset page to 1 when filtering
    // Preserve the current isActive filter when changing status filter
    await loadAdvertisements(
      status: status,
      isActive: _currentIsActive, // Preserve current isActive filter
      page: 1,
      updateIsActive: false, // Don't update isActive
      updateStatus: true, // Explicitly update status
    );
  }

  /// Refresh
  Future<void> refresh() async {
    await Future.wait([
      loadProducts(),
      loadAdvertisements(
        status: _currentStatus,
        isActive: _currentIsActive,
        updateIsActive: false,
        updateStatus: false,
      ),
    ]);
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
