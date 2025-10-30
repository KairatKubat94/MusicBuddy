import 'package:flutter/material.dart';
import '../fake_data.dart';
import '../models/track.dart';
import '../models/user.dart';
import '../widgets/hover_card.dart';
import 'user_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<User> users;

  const SearchScreen({Key? key, required this.users}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  List<User> get _filteredUsers {
    final q = _searchQuery.toLowerCase().trim();
    if (q.isEmpty) return [];
    return widget.users.where((user) {
      if (user.name.toLowerCase().contains(q)) return true;
      if (user.genres.any((g) => g.toLowerCase().contains(q))) return true;
      if (user.nowPlayingTrack?.toLowerCase().contains(q) ?? false) return true;
      return false;
    }).toList();
  }

  List<Track> get _filteredTracks {
    final q = _searchQuery.toLowerCase().trim();
    if (q.isEmpty) return [];
    return sampleTracks.where((track) {
      if (track.title.toLowerCase().contains(q)) return true;
      if (track.artist.toLowerCase().contains(q)) return true;
      if (track.album.toLowerCase().contains(q)) return true;
      return false;
    }).toList();
  }

  void _updateSearch(String query) {
    setState(() => _searchQuery = query);
  }

  void _playTrack(Track track) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Играет: ${track.title} - ${track.artist}')),
    );
  }

  Widget _buildEmptySearchMessage() {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search,
            size: 64,
            color: theme.colorScheme.onSurface.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text('Начните поиск...',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            )),
        ],
      ),
    );
  }

  Widget _buildNoResultsMessage() {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.sentiment_dissatisfied,
            size: 64,
            color: theme.colorScheme.onSurface.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text('Ничего не найдено',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            )),
          if (_searchQuery.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Попробуйте изменить запрос',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              )),
          ],
        ],
      ),
    );
  }

  Widget _buildTrackCard(Track track) {
    final theme = Theme.of(context);
    return HoverCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Album art
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  track.coverEmoji ?? '🎵',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Track info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(track.title,
                    style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(track.artist,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                    )),
                  const SizedBox(height: 2),
                  Text(track.album,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.5),
                    )),
                ],
              ),
            ),
            // Play button
            IconButton(
              icon: const Icon(Icons.play_circle_filled),
              iconSize: 32,
              color: theme.colorScheme.primary,
              onPressed: () => _playTrack(track),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserCard(User user) {
    final theme = Theme.of(context);
    return HoverCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => UserDetailScreen(user: user)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: theme.colorScheme.surface,
              child: Text(user.avatarEmoji ?? user.name[0],
                style: TextStyle(fontSize: user.avatarEmoji != null ? 16 : 14)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.name,
                    style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text('Совпадение вкусов: ${user.matchPercentage}%',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    )),
                  if (user.nowPlayingTrack != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.headphones, size: 16),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(user.nowPlayingTrack!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: user.genres.map((g) => Chip(
                      label: Text(g),
                      backgroundColor: theme.colorScheme.surfaceVariant,
                      side: BorderSide.none,
                    )).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _searchController,
            onChanged: _updateSearch,
            decoration: InputDecoration(
              hintText: 'Поиск по имени, песне или жанру...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: theme.colorScheme.surfaceVariant,
            ),
          ),
        ),
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Пользователи'),
            Tab(text: 'Треки'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // Users tab
              _searchQuery.isEmpty
                  ? _buildEmptySearchMessage()
                  : _filteredUsers.isEmpty
                      ? _buildNoResultsMessage()
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: _filteredUsers.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (_, i) => _buildUserCard(_filteredUsers[i]),
                        ),
              // Tracks tab
              _searchQuery.isEmpty
                  ? _buildEmptySearchMessage()
                  : _filteredTracks.isEmpty
                      ? _buildNoResultsMessage()
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: _filteredTracks.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (_, i) => _buildTrackCard(_filteredTracks[i]),
                        ),
            ],
          ),
        ),
      ],
    );
  }
}
