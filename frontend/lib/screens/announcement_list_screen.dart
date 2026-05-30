import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/announcement.dart';
import '../models/category.dart';
import '../providers/announcement_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/announcement_card.dart';
import 'announcement_form_screen.dart';

class AnnouncementListScreen extends StatefulWidget {
  const AnnouncementListScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  State<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
  final _searchController = TextEditingController();
  int? _categoryId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AnnouncementProvider>().loadCategories();
      context.read<AnnouncementProvider>().loadAnnouncements();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() {
    return context.read<AnnouncementProvider>().loadAnnouncements(
      search: _searchController.text.trim(),
      categoryId: _categoryId,
    );
  }

  void _openForm([Announcement? announcement]) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AnnouncementFormScreen(announcement: announcement),
      ),
    );
  }

  Future<void> _confirmDelete(Announcement announcement) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete announcement?'),
        content: Text('This will remove "${announcement.title}".'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true || !mounted) return;
    await context.read<AnnouncementProvider>().deleteAnnouncement(
      announcement.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = Consumer2<AnnouncementProvider, AuthProvider>(
      builder: (context, provider, auth, _) {
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      decoration: const InputDecoration(
                        hintText: 'Search announcements',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onSubmitted: (_) => _refresh(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filledTonal(
                    tooltip: 'Search',
                    onPressed: _refresh,
                    icon: const Icon(Icons.tune),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int?>(
                initialValue: _categoryId,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  prefixIcon: Icon(Icons.folder_outlined),
                ),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text('All categories'),
                  ),
                  ...provider.categories.map(
                    (AnnouncementCategory category) => DropdownMenuItem<int?>(
                      value: category.id,
                      child: Text(category.categoryName),
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() => _categoryId = value);
                  _refresh();
                },
              ),
              const SizedBox(height: 16),
              if (provider.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    provider.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              if (provider.isLoading && provider.announcements.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (provider.announcements.isEmpty)
                const _ListEmptyState()
              else
                ...provider.announcements.map(
                  (announcement) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AnnouncementCard(
                      announcement: announcement,
                      canManage: auth.user?.isAdmin ?? false,
                      onEdit: () => _openForm(announcement),
                      onDelete: () => _confirmDelete(announcement),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );

    if (!widget.showAppBar) return body;

    return Scaffold(
      appBar: AppBar(title: const Text('Announcements')),
      body: body,
      floatingActionButton: context.watch<AuthProvider>().user?.isAdmin ?? false
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add),
              label: const Text('New'),
            )
          : null,
    );
  }
}

class _ListEmptyState extends StatelessWidget {
  const _ListEmptyState();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: Text('No announcements match your filters.')),
      ),
    );
  }
}
