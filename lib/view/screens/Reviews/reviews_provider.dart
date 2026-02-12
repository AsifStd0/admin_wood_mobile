import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/enums/loading_state.dart';
import 'package:wood_service_admin/core/locator/service_locator.dart';
import 'package:wood_service_admin/core/services/dashboard_service.dart';
import 'package:wood_service_admin/data/models/review_model.dart';
import 'package:wood_service_admin/data/models/user_model.dart';

/// Reviews Management Provider for state management
class ReviewsProvider extends ChangeNotifier {
  final DashboardService _dashboardService = locator<DashboardService>();

  // State
  LoadingState _loadingState = LoadingState.initial;
  String? _errorMessage;

  // Review Data
  ReviewListResponse? _reviewList;
  int _currentPage = 1;
  final int _limit = 10;

  // Getters
  LoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _loadingState == LoadingState.loading;

  ReviewListResponse? get reviewList => _reviewList;
  List<ReviewModel> get reviews => _reviewList?.reviews ?? [];
  PaginationInfo? get pagination => _reviewList?.pagination;
  int get currentPage => _currentPage;

  /// Calculate counts from reviews list
  Map<String, int> get counts {
    final allReviews = reviews;
    return {
      'total': allReviews.length,
      'approved': allReviews.where((r) => r.isApproved).length,
      'pending': allReviews.where((r) => !r.isApproved).length,
    };
  }

  /// Load Reviews
  Future<void> loadReviews({int? page}) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;

    if (page != null) _currentPage = page;

    notifyListeners();

    try {
      final response = await _dashboardService.getReviews(
        page: _currentPage,
        limit: _limit,
      );

      if (response.success) {
        _reviewList = response;
        _loadingState = LoadingState.success;
      } else {
        _errorMessage = response.message;
        _loadingState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load reviews: ${e.toString()}';
      _loadingState = LoadingState.error;
    } finally {
      notifyListeners();
    }
  }

  /// Load next page
  Future<void> loadNextPage() async {
    if (pagination != null && _currentPage < pagination!.pages) {
      await loadReviews(page: _currentPage + 1);
    }
  }

  /// Load previous page
  Future<void> loadPreviousPage() async {
    if (_currentPage > 1) {
      await loadReviews(page: _currentPage - 1);
    }
  }

  /// Update review approval status
  Future<bool> updateReviewApproval(String reviewId, bool isApproved) async {
    try {
      final success = await _dashboardService.updateReviewApproval(
        reviewId,
        isApproved,
      );

      if (success) {
        // Update local state
        final reviewIndex = reviews.indexWhere((r) => r.id == reviewId);
        if (reviewIndex != -1 && _reviewList != null) {
          final updatedReview = ReviewModel(
            id: reviews[reviewIndex].id,
            orderId: reviews[reviewIndex].orderId,
            serviceId: reviews[reviewIndex].serviceId,
            buyerId: reviews[reviewIndex].buyerId,
            sellerId: reviews[reviewIndex].sellerId,
            rating: reviews[reviewIndex].rating,
            comment: reviews[reviewIndex].comment,
            images: reviews[reviewIndex].images,
            isApproved: isApproved,
            createdAt: reviews[reviewIndex].createdAt,
            updatedAt: DateTime.now(),
          );
          _reviewList = ReviewListResponse(
            success: _reviewList!.success,
            message: _reviewList!.message,
            reviews: [
              ...reviews.sublist(0, reviewIndex),
              updatedReview,
              ...reviews.sublist(reviewIndex + 1),
            ],
            pagination: _reviewList!.pagination,
          );
          notifyListeners();
        }
      }

      return success;
    } catch (e) {
      _errorMessage = 'Failed to update review: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  /// Refresh reviews
  Future<void> refresh() async {
    await loadReviews();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
