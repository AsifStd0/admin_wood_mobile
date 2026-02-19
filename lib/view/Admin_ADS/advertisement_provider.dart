import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/advertisement_model.dart';
import 'package:wood_service_admin/data/models/service_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Advertisement Management Provider for state management
class AdvertisementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Advertisement Data
  AdvertisementListResponse? _advertisementList;
  bool? _currentIsActive; // null = all, true = active, false = inactive
  String? _currentStatus; // null = all, 'pending', 'approved', 'rejected'
  int _currentPage = 1;
  final int _limit = 10;

  // Services for dropdown
  List<ServiceModel> _services = [];
  LoadingState _servicesLoadingState = LoadingState.initial;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  AdvertisementListResponse? get advertisementList => _advertisementList;
  List<AdvertisementModel> get advertisements =>
      _advertisementList?.advertisements ?? [];
  PaginationInfo? get pagination => _advertisementList?.pagination;
  bool? get currentIsActive => _currentIsActive;
  String? get currentStatus => _currentStatus;
  int get currentPage => _currentPage;

  List<ServiceModel> get services => _services;
  bool get isLoadingServices => _servicesLoadingState == LoadingState.loading;

  /// Load Advertisements
  Future<void> loadAdvertisements({
    bool? isActive,
    String? status,
    int? page,
    bool updateIsActive = false, // Flag to indicate isActive should be updated
    bool updateStatus = false, // Flag to indicate status should be updated
  }) async {
    _loadingState = LoadingState.loading;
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
      _currentPage = page;
      log("Setting _currentPage to: $page");
    }

    log(
      "AFTER state update - _currentIsActive: $_currentIsActive, _currentStatus: $_currentStatus, _currentPage: $_currentPage",
    );

    notifyListeners();

    try {
      // Use the updated state values for API call
      // Explicitly ensure null values are passed correctly
      final apiIsActive = _currentIsActive;
      final apiStatus =
          _currentStatus; // null means "All", don't filter by status

      log(
        "Making API call - page: $_currentPage, isActive: $apiIsActive, status: $apiStatus",
      );
      log(
        "State values being used - _currentIsActive: $_currentIsActive, _currentStatus: $_currentStatus",
      );
      if (apiStatus == null) {
        log("Status is null - will show ALL statuses (no status filter)");
      }
      if (apiIsActive == null) {
        log(
          "isActive is null - will show ALL active statuses (no isActive filter)",
        );
      }
      log("apiIsActive: $apiIsActive, apiStatus: $apiStatus");
      final response = await _dashboardService.getAdvertisements(
        page: _currentPage,
        limit: _limit,
        isActive: apiIsActive,
        status: apiStatus,
      );

      if (response.success) {
        _advertisementList = response;
        _loadingState = LoadingState.success;
        log(
          "Advertisements loaded successfully: ${response.advertisements.length} items",
        );
        log(
          "Advertisements status breakdown: ${response.advertisements.map((a) => a.status).toList()}",
        );
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
        log("Failed to load advertisements: ${response.message}");
      }
    } catch (e) {
      _errorMessage = 'Failed to load advertisements: ${e.toString()}';
      _loadingState = LoadingState.error;
      log("Load advertisements error: $e");
    } finally {
      notifyListeners();
    }
  }

  /// Load Services for dropdown
  Future<void> loadServices() async {
    _servicesLoadingState = LoadingState.loading;
    notifyListeners();

    try {
      final response = await _dashboardService.getServices(
        page: 1,
        limit: 100, // Load more services for selection
      );

      if (response.success) {
        _services = response.services;
        _servicesLoadingState = LoadingState.success;
      } else {
        _servicesLoadingState = LoadingState.error;
      }
    } catch (e) {
      _servicesLoadingState = LoadingState.error;
      log("Load services error: $e");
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
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.createAdvertisement(
        serviceId: serviceId,
        position: position,
        startDate: startDate,
        endDate: endDate,
      );

      if (response != null && response.success) {
        _loadingState = LoadingState.success;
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
        _loadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to create advertisement: ${e.toString()}';
      _loadingState = LoadingState.error;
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
    _loadingState = LoadingState.loading;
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
        _loadingState = LoadingState.success;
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
        _loadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to update advertisement: ${e.toString()}';
      _loadingState = LoadingState.error;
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
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _dashboardService.approveAdvertisement(
        id: id,
        position: position,
      );

      if (response != null && response.success) {
        _loadingState = LoadingState.success;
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
        _loadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to approve advertisement: ${e.toString()}';
      _loadingState = LoadingState.error;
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
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      log("Rejecting advertisement: $id with reason: $reason");
      final response = await _dashboardService.rejectAdvertisement(
        id: id,
        reason: reason,
      );

      if (response != null && response.success) {
        _loadingState = LoadingState.success;
        log("Advertisement rejected successfully, refreshing list");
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
        _loadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to reject advertisement: ${e.toString()}';
      _loadingState = LoadingState.error;
      log("Reject advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Delete Advertisement
  Future<bool> deleteAdvertisement(String id) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _dashboardService.deleteAdvertisement(id);

      if (success) {
        _loadingState = LoadingState.success;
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
        _loadingState = LoadingState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to delete advertisement: ${e.toString()}';
      _loadingState = LoadingState.error;
      log("Delete advertisement error: $e");
      notifyListeners();
      return false;
    }
  }

  /// Filter by Active Status
  Future<void> filterByActiveStatus(bool? isActive) async {
    log("filterByActiveStatus called with: $isActive");
    log(
      "Current state before filter - _currentIsActive: $_currentIsActive, _currentStatus: $_currentStatus",
    );
    // Always reload when switching filters, even if going back to "All Active" (null)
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

  /// Filter by Status
  Future<void> filterByStatus(String? status) async {
    log("filterByStatus called with: $status");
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

  /// Go to Next Page
  Future<void> nextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadAdvertisements(
        page: _currentPage + 1,
        status: _currentStatus,
        isActive: _currentIsActive,
        updateIsActive: false,
        updateStatus: false,
      );
    }
  }

  /// Go to Previous Page
  Future<void> previousPage() async {
    if (_currentPage > 1) {
      await loadAdvertisements(
        page: _currentPage - 1,
        status: _currentStatus,
        isActive: _currentIsActive,
        updateIsActive: false,
        updateStatus: false,
      );
    }
  }

  /// Go to Specific Page
  Future<void> goToPage(int page) async {
    if (pagination != null && page >= 1 && page <= pagination!.pages) {
      await loadAdvertisements(
        page: page,
        status: _currentStatus,
        isActive: _currentIsActive,
        updateIsActive: false,
        updateStatus: false,
      );
    }
  }

  /// Refresh
  Future<void> refresh() async {
    log(
      "Refreshing advertisements with current filters - status: $_currentStatus, isActive: $_currentIsActive",
    );
    await loadAdvertisements(
      status: _currentStatus,
      isActive: _currentIsActive,
      updateIsActive: false, // Don't update, just use current
      updateStatus: false, // Don't update, just use current
    );
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
