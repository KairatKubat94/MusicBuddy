class Track {
  final String title;
  final String artist;
  final String album;
  final String? coverUrl;
  final String? coverEmoji;

  Track({
    required this.title,
    required this.artist,
    required this.album,
    this.coverUrl,
    this.coverEmoji,
  }) : assert(coverUrl != null || coverEmoji != null,
            'Either coverUrl or coverEmoji must be provided');
}