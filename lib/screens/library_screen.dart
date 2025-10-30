import 'package:flutter/material.dart';
import '../models/playlist.dart';
import '../widgets/hover_card.dart';

class LibraryScreen extends StatelessWidget {
  final List<Playlist> playlists;

  const LibraryScreen({Key? key, required this.playlists}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: ListView.separated(
          itemCount: playlists.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final p = playlists[index];
            return HoverCard(
              onTap: () {},
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(child: Text(p.title[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white)),
                        const SizedBox(height: 4),
                        Text('${p.trackCount} tracks', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[400])),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
