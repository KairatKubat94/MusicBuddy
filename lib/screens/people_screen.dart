import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/hover_card.dart';
import 'chat_screen.dart';
import 'user_detail_screen.dart';

class PeopleScreen extends StatefulWidget {
  final List<User> users;

  const PeopleScreen({Key? key, required this.users}) : super(key: key);

  @override
  State<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends State<PeopleScreen> with SingleTickerProviderStateMixin {
  final Set<User> _likedUsers = {};
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleLike(User user) {
    setState(() {
      if (_likedUsers.contains(user)) {
        _likedUsers.remove(user);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Удалено из друзей: ${user.name}')),
        );
      } else {
        _likedUsers.add(user);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Запрос отправлен пользователю ${user.name}')),
        );
      }
    });
  }

  void _openChat(User user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChatScreen(user: user)),
    );
  }

  Widget _buildUserCard(User user) {
    final theme = Theme.of(context);
    return HoverCard(
      onTap: () => Navigator.push(
        context, 
        MaterialPageRoute(builder: (_) => UserDetailScreen(user: user))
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
                  const SizedBox(height: 4),
                  if (user.nowPlayingTrack != null) ...[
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
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(_likedUsers.contains(user) 
                    ? Icons.favorite 
                    : Icons.favorite_border),
                  color: theme.colorScheme.primary,
                  onPressed: () => _toggleLike(user),
                ),
                IconButton(
                  icon: const Icon(Icons.message_outlined),
                  onPressed: () => _openChat(user),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Все'),
              Tab(text: 'Друзья'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // All users tab
                ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: widget.users.length,
                  itemBuilder: (context, index) => _buildUserCard(widget.users[index]),
                ),
                // Liked users tab
                _likedUsers.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.favorite_border,
                            size: 48,
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          Text('Пока нет друзей',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                            )),
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      children: _likedUsers.map(_buildUserCard).toList(),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
