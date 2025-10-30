import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/hover_card.dart';
import 'chat_screen.dart';

class UserDetailScreen extends StatefulWidget {
  final User user;

  const UserDetailScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isLiked 
            ? 'Запрос отправлен пользователю ${widget.user.name}'
            : 'Удалено из друзей: ${widget.user.name}'),
        ),
      );
    });
  }

  void _openChat() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChatScreen(user: widget.user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.name),
        actions: [
          IconButton(
            icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border),
            color: theme.colorScheme.primary,
            onPressed: _toggleLike,
          ),
          IconButton(
            icon: const Icon(Icons.message_outlined),
            onPressed: _openChat,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: theme.colorScheme.surface,
                  child: Text(widget.user.avatarEmoji ?? widget.user.name[0],
                    style: TextStyle(fontSize: widget.user.avatarEmoji != null ? 32 : 24)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.user.name,
                        style: theme.textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text('Совпадение вкусов: ${widget.user.matchPercentage}%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        )),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Genres section
            Text('Любимые жанры',
              style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.user.genres.map((g) => Chip(
                label: Text(g),
                backgroundColor: theme.colorScheme.surfaceVariant,
                side: BorderSide.none,
              )).toList(),
            ),
            const SizedBox(height: 24),
            // Now playing section
            if (widget.user.nowPlayingTrack != null) ...[
              Text('Сейчас играет 🎵',
                style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              HoverCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.music_note),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.user.nowPlayingTrack!,
                              style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text('Now Playing',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                              )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            // Playlists section
            Text('Плейлисты',
              style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.user.playlists.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final pl = widget.user.playlists[index];
                return HoverCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceVariant,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(pl.title[0],
                              style: theme.textTheme.titleLarge),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(pl.title,
                                style: theme.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text('${pl.trackCount} треков',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                                )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

