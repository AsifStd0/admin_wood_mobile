import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucement_model.dart';
import 'package:wood_service_admin/Manage_Announcement/annoucment_provider.dart';
import 'package:wood_service_admin/Manage_Announcement/widgets/announcement_card.dart';
import 'package:wood_service_admin/Manage_Announcement/widgets/announcement_detail_bottom_sheet.dart';
import 'package:wood_service_admin/Manage_Announcement/widgets/announcement_search_filters.dart';
import 'package:wood_service_admin/Manage_Announcement/widgets/announcement_statistics_grid.dart';
import 'package:wood_service_admin/Manage_Announcement/widgets/pagination_widget.dart';
import 'package:wood_service_admin/admin_new/custom_screen/create_announcement_screen.dart';
import 'package:wood_service_admin/view/widgets/custom_appbar.dart';

class AnnouncementManagementScreen extends StatefulWidget {
  const AnnouncementManagementScreen({super.key});

  @override
  State<AnnouncementManagementScreen> createState() =>
      _AnnouncementManagementScreenState();
}

class _AnnouncementManagementScreenState
    extends State<AnnouncementManagementScreen> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Load announcements on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<AnnouncementProvider>();
      provider.loadAnnouncements();
      provider.loadAnnouncementStats();
    });
  }

  // Convert AnnouncementModel list to Announcement list
  List<Announcement> getAnnouncements(AnnouncementProvider provider) {
    return provider.announcements
        .map((announcementModel) => announcementModel.toAnnouncement())
        .toList();
  }

  List<Announcement> getFilteredAnnouncements(AnnouncementProvider provider) {
    var filtered = getAnnouncements(provider);

    // Apply search filter (already handled by provider, but keeping for client-side filtering if needed)
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((announcement) {
        return announcement.title.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            announcement.message.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            announcement.type.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            );
      }).toList();
    }

    // Sort by date (newest first)
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return filtered;
  }

  void _showAnnouncementDetails(
    Announcement announcement,
    AnnouncementProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AnnouncementDetailBottomSheet(
        announcement: announcement,
        onEdit: () => _editAnnouncement(announcement, provider),
        onSend: () => _sendAnnouncement(announcement, provider),
        onDelete: () => _deleteAnnouncement(announcement, provider),
      ),
    );
  }

  void _editAnnouncement(
    Announcement announcement,
    AnnouncementProvider provider,
  ) async {
    // Navigate to edit screen (reuse create screen)
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CreateAnnouncementScreen(announcementId: announcement.id),
      ),
    );

    if (result == true) {
      provider.refresh();
    }
  }

  void _sendAnnouncement(
    Announcement announcement,
    AnnouncementProvider provider,
  ) async {
    if (announcement.status != 'draft') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Only draft announcements can be sent'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Announcement'),
        content: Text(
          'Are you sure you want to send "${announcement.title}" to ${announcement.recipients.length} recipient groups?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Send'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await provider.sendAnnouncement(announcement.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Announcement sent successfully'
                  : 'Failed to send announcement',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  void _deleteAnnouncement(
    Announcement announcement,
    AnnouncementProvider provider,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Announcement'),
        content: Text(
          'Are you sure you want to delete "${announcement.title}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await provider.deleteAnnouncement(announcement.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success
                  ? 'Announcement deleted successfully'
                  : 'Failed to delete announcement',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Announcement Management',
        showBackButton: true,
      ),
      backgroundColor: Colors.grey[50],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateAnnouncementScreen(),
            ),
          );

          if (result == true && mounted) {
            context.read<AnnouncementProvider>().refresh();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text(
          'New Announcement',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Consumer<AnnouncementProvider>(
          builder: (context, provider, child) {
            // Debug logging
            debugPrint(
              'AnnouncementScreen - isLoading: ${provider.isLoading}, announcements: ${provider.announcements.length}, error: ${provider.errorMessage}',
            );

            // Show loading only on initial load (when there's no data at all)
            // Don't show loading when filtering returns empty results
            final hasLoadedBefore = provider.announcementList != null;
            if (provider.isLoading && !hasLoadedBefore) {
              return _buildLoadingScreen();
            }

            // Show error if no data and there's an error message
            if (provider.errorMessage != null &&
                provider.announcements.isEmpty &&
                !provider.isLoading) {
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
                    AnnouncementStatisticsGrid(provider: provider),
                    const SizedBox(height: 24),

                    // Search and Filters
                    AnnouncementSearchFilters(
                      provider: provider,
                      searchQuery: _searchQuery,
                      onSearchChanged: (query) {
                        setState(() => _searchQuery = query);
                        provider.loadAnnouncements(search: query);
                      },
                    ),
                    const SizedBox(height: 20),

                    // Announcements List Header
                    _buildListHeader(provider),
                    const SizedBox(height: 16),

                    // Announcements List
                    _buildAnnouncementsList(provider),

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
          Text('Loading announcements...'),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(AnnouncementProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Error loading announcements',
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

  Widget _buildListHeader(AnnouncementProvider provider) {
    return Row(
      children: [
        Text(
          'Announcements (${getFilteredAnnouncements(provider).length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAnnouncementsList(AnnouncementProvider provider) {
    final displayAnnouncements = getFilteredAnnouncements(provider);

    return displayAnnouncements.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayAnnouncements.length,
            itemBuilder: (context, index) {
              final announcement = displayAnnouncements[index];
              return AnnouncementCard(
                announcement: announcement,
                onTap: () => _showAnnouncementDetails(announcement, provider),
                onEdit: () => _editAnnouncement(announcement, provider),
                onSend: () => _sendAnnouncement(announcement, provider),
                onDelete: () => _deleteAnnouncement(announcement, provider),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.announcement_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No announcements found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first announcement to get started',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateAnnouncementScreen(),
                ),
              );

              if (result == true && mounted) {
                context.read<AnnouncementProvider>().refresh();
              }
            },
            icon: const Icon(Icons.add, size: 16),
            label: const Text('Create Announcement'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
