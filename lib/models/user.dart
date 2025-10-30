import 'playlist.dart';

class User {
  final String name;
  final List<String> genres;
  final List<Playlist> playlists;
  final String? avatarEmoji;
  final String? nowPlayingTrack;
  final int matchPercentage;

  User({
    required this.name, 
    required this.genres, 
    required this.playlists,
    this.avatarEmoji,
    this.nowPlayingTrack,
    this.matchPercentage = 0,
  });
}
