import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/view/screens/Reviews/review_model.dart';
import 'package:wood_service_admin/view/screens/Reviews/reviews_provider.dart';
import 'package:wood_service_admin/view/screens/Reviews/widgets/pagination_widget.dart';
import 'package:wood_service_admin/view/screens/Reviews/widgets/review_card.dart';
import 'package:wood_service_admin/view/screens/Reviews/widgets/review_detail_bottom_sheet.dart';
import 'package:wood_service_admin/view/screens/Reviews/widgets/review_statistics_grid.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  String _searchQuery = '';
  String _filterStatus = 'all'; // all, approved, pending

  @override
  void initState() {
    super.initState();
    // Load reviews on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReviewsProvider>().loadReviews();
    });
  }

  // Convert ReviewModel list to Review list
  List<Review> getReviews(ReviewsProvider provider) {
    return provider.reviews
        .map((reviewModel) => reviewModel.toReview())
        .toList();
  }

  List<Review> getFilteredReviews(ReviewsProvider provider) {
    var filtered = getReviews(provider);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((review) {
        return review.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            review.buyerName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            review.sellerName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            review.productName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            review.comment.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply status filter
    if (_filterStatus == 'approved') {
      filtered = filtered.where((review) => review.isApproved).toList();
    } else if (_filterStatus == 'pending') {
      filtered = filtered.where((review) => !review.isApproved).toList();
    }

    // Sort by date (newest first)
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return filtered;
  }

  void _updateReviewApproval(
    Review review,
    bool isApproved,
    ReviewsProvider provider,
  ) async {
    final success = await provider.updateReviewApproval(review.id, isApproved);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Review ${isApproved ? 'approved' : 'rejected'} successfully'
                : 'Failed to update review',
          ),
          backgroundColor: success ? Colors.green : Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
    }
  }

  void _showReviewDetails(Review review, ReviewsProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ReviewDetailBottomSheet(
        review: review,
        onApprove: () => _updateReviewApproval(review, true, provider),
        onReject: () => _updateReviewApproval(review, false, provider),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Reviews Management', showBackButton: true),
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Consumer<ReviewsProvider>(
          builder: (context, provider, child) {
            // Show loading on initial load
            if (provider.isLoading && provider.reviews.isEmpty) {
              return _buildLoadingScreen();
            }

            // Show error if no data
            if (provider.errorMessage != null && provider.reviews.isEmpty) {
              return _buildErrorScreen(provider);
            }

            return RefreshIndicator(
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Grid
                    ReviewStatisticsGrid(provider: provider),
                    const SizedBox(height: 24),

                    // Search and Filters
                    _buildSearchAndFilters(provider),
                    const SizedBox(height: 20),

                    // Reviews List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Reviews List
                    _buildReviewsList(provider),

                    // Pagination
                    PaginationWidget(provider: provider),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading reviews...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(ReviewsProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading reviews',
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => provider.refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(ReviewsProvider provider) {
    return Column(
      children: [
        // Search Bar
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Icon(Icons.search, color: Colors.grey, size: 20),
              ),
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: const InputDecoration(
                    hintText:
                        'Search reviews by buyer, seller, product, or comment...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                  onPressed: () => setState(() => _searchQuery = ''),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children:
                [
                      {'label': 'All', 'status': 'all'},
                      {'label': 'Approved', 'status': 'approved'},
                      {'label': 'Pending', 'status': 'pending'},
                    ]
                    .map(
                      (item) => Container(
                        margin: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(item['label']!),
                          selected: _filterStatus == item['status'],
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _filterStatus = item['status']!);
                            }
                          },
                          selectedColor: Colors.blue,
                          labelStyle: TextStyle(
                            color: _filterStatus == item['status']
                                ? Colors.white
                                : Colors.grey[700],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildListHeader(ReviewsProvider provider) {
    return Row(
      children: [
        Text(
          'Reviews (${getFilteredReviews(provider).length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsList(ReviewsProvider provider) {
    final displayReviews = getFilteredReviews(provider);

    return displayReviews.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayReviews.length,
            itemBuilder: (context, index) {
              final review = displayReviews[index];
              return ReviewCard(
                review: review,
                onTap: () => _showReviewDetails(review, provider),
                onApprove: () => _updateReviewApproval(review, true, provider),
                onReject: () => _updateReviewApproval(review, false, provider),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.reviews_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No reviews found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _searchQuery = '';
                _filterStatus = 'all';
              });
            },
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('Reset Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
