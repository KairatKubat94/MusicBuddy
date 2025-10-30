import 'dart:async';
import 'track.dart';

/// Fake API function that returns a list of Tracks matching [query].
/// Currently returns generated tracks after a short delay.
Future<List<Track>> searchTracks(String query) async {
  // Simulate network latency
  await Future.delayed(Duration(milliseconds: 500));

  if (query.trim().isEmpty) return [];

  // Use a placeholder image service for artwork. This works fine on web.
  return List<Track>.generate(8, (i) {
    final idx = i + 1;
    final trackName = '$query Track $idx';
    final artist = 'Artist $idx';
    final artwork = 'https://via.placeholder.com/100?text=${Uri.encodeComponent('$query $idx')}';
    return Track(trackName: trackName, artistName: artist, artworkUrl: artwork);
  });
}
