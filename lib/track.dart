// Simple Track model used by the Music Buddy MVP
class Track {
  final String trackName;
  final String artistName;
  final String artworkUrl;

  Track({required this.trackName, required this.artistName, required this.artworkUrl});

  Map<String, dynamic> toMap() => {
        'trackName': trackName,
        'artistName': artistName,
        'artworkUrl': artworkUrl,
      };

  factory Track.fromMap(Map<String, dynamic> m) => Track(
        trackName: m['trackName'] ?? '',
        artistName: m['artistName'] ?? '',
        artworkUrl: m['artworkUrl'] ?? '',
      );
}
