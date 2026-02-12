import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/announcement_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Announcement Management Provider for state management
class AnnouncementProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Announcement Data
  AnnouncementListResponse? _announcementList;
  AnnouncementStatsResponse? _announcementStats;
  String? _currentStatus; // null = all, 'draft', 'sent'
  String? _currentType; // null = all, 'General', 'Urgent', etc.
  String? _currentPriority; // null = all, 'Low', 'Normal', etc.
  String? _searchQuery;
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  AnnouncementListResponse? get announcementList => _announcementList;
  List<AnnouncementModel> get announcements =>
      _announcementList?.announcements ?? [];
  PaginationInfo? get pagination => _announcementList?.pagination;
  AnnouncementStats? get stats => _announcementStats?.stats;
  String get currentStatus => _currentStatus ?? 'all';
  String? get currentType => _currentType;
  String? get currentPriority => _currentPriority;
  String? get searchQuery => _searchQuery;
  int get currentPage => _currentPage;

  /// Load Announcement Statistics
  Future<void> loadAnnouncementStats() async {
    try {
      final response = await _dashboardService.getAnnouncementStatistics();
      if (response.success) {
        _announcementStats = response;
        notifyListeners();
      }
    } catch (e) {
      log("Load announcement stats error: $e");
    }
  }

  /// Load Announcements
  Future<void> loadAnnouncements({
    String? status,
    String? type,
    String? priority,
    String? search,
    int? page,
  }) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (status != null) _currentStatus = status == 'all' ? null : status;
    if (type != null) _currentType = type == 'all' ? null : type;
    if (priority != null)
      _currentPriority = priority == 'all' ? null : priority;
    if (search != null) _searchQuery = search.isEmpty ? null : search;
    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getAnnouncements(
        status: _currentStatus,
        type: _currentType,
        priority: _currentPriority,
        search: _searchQuery,
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _announcementList = response;
        _loadingState = LoadingState.success;
        log(
          "Announcements loaded successfully: ${response.announcements.length} items",
        );
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
        log("Failed to load announcements: ${response.message}");
      }
    } catch (e) {
      _errorMessage = 'Failed to load announcements: ${e.toString()}';
      _loadingState = LoadingState.error;
      log("Exception loading announcements: $e");
    } finally {
      log(
        "Loading state after load: $_loadingState, announcements count: ${_announcementList?.announcements.length ?? 0}",
      );
      notifyListeners();
    }
  }

  /// Create Announcement
  Future<AnnouncementModel?> createAnnouncement(
    Map<String, dynamic> announcementData,
  ) async {
    try {
      final announcement = await _dashboardService.createAnnouncement(
        announcementData,
      );

      if (announcement != null) {
        // Refresh list
        await loadAnnouncements();
        await loadAnnouncementStats();
        return announcement;
      }
      return null;
    } catch (e) {
      _errorMessage = 'Failed to create announcement: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }

  /// Update Announcement
  Future<AnnouncementModel?> updateAnnouncement(
    String announcementId,
    Map<String, dynamic> announcementData,
  ) async {
    try {
      final announcement = await _dashboardService.updateAnnouncement(
        announcementId,
        announcementData,
      );

      if (announcement != null) {
        // Refresh list
        await loadAnnouncements();
        await loadAnnouncementStats();
        return announcement;
      }
      return null;
    } catch (e) {
      _errorMessage = 'Failed to update announcement: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }

  /// Send Draft Announcement
  Future<bool> sendAnnouncement(String announcementId) async {
    try {
      final success = await _dashboardService.sendAnnouncement(announcementId);

      if (success) {
        // Refresh list
        await loadAnnouncements();
        await loadAnnouncementStats();
      }

      return success;
    } catch (e) {
      _errorMessage = 'Failed to send announcement: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Delete Announcement
  Future<bool> deleteAnnouncement(String announcementId) async {
    try {
      final success = await _dashboardService.deleteAnnouncement(
        announcementId,
      );

      if (success) {
        // Refresh list
        await loadAnnouncements();
        await loadAnnouncementStats();
      }

      return success;
    } catch (e) {
      _errorMessage = 'Failed to delete announcement: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Filter by status
  Future<void> filterByStatus(String status) async {
    log("Filter by status: $status");
    // Don't reload if the status is already the same
    final newStatus = status == 'all' ? null : status;
    log("New status: $newStatus");
    if (_currentStatus == newStatus) return;

    await loadAnnouncements(status: status, page: 1);
    log("Announcements loaded");
  }

  /// Filter by type
  Future<void> filterByType(String type) async {
    // Don't reload if the type is already the same
    final newType = type == 'all' ? null : type;
    if (_currentType == newType) return;

    await loadAnnouncements(type: type, page: 1);
  }

  /// Filter by priority
  Future<void> filterByPriority(String priority) async {
    // Don't reload if the priority is already the same
    final newPriority = priority == 'all' ? null : priority;
    if (_currentPriority == newPriority) return;

    await loadAnnouncements(priority: priority, page: 1);
  }

  /// Set search query
  void setSearchQuery(String query) {
    _searchQuery = query.isEmpty ? null : query;
    notifyListeners();
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadAnnouncements(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadAnnouncements(page: _currentPage - 1);
    }
  }

  /// Refresh announcements
  Future<void> refresh() async {
    await loadAnnouncements();
    await loadAnnouncementStats();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
