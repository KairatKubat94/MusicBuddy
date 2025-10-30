import 'models/playlist.dart';
import 'models/track.dart';
import 'models/user.dart';

final List<Playlist> samplePlaylists = [
  Playlist(title: 'Morning Boost', trackCount: 18),
  Playlist(title: 'Chill Vibes', trackCount: 25),
  Playlist(title: 'Road Trip', trackCount: 40),
  Playlist(title: 'Focus Beats', trackCount: 30),
  Playlist(title: 'Workout Mix', trackCount: 22),
  Playlist(title: 'Indie Discoveries', trackCount: 14),
  Playlist(title: 'Late Night', trackCount: 12),
];

final List<User> sampleUsers = [
  User(
    name: 'Alice',
    genres: ['Pop', 'Indie'],
    playlists: [samplePlaylists[1], samplePlaylists[5]],
    avatarEmoji: '🌸',
    nowPlayingTrack: 'The Lumineers - Ho Hey',
    matchPercentage: 85,
  ),
  User(
    name: 'Bob',
    genres: ['Jazz', 'Blues'],
    playlists: [samplePlaylists[2]],
    avatarEmoji: '🎷',
    nowPlayingTrack: 'Miles Davis - So What',
    matchPercentage: 65,
  ),
  User(
    name: 'Charlie',
    genres: ['EDM', 'Pop'],
    playlists: [samplePlaylists[0], samplePlaylists[3]],
    avatarEmoji: '🎧',
    nowPlayingTrack: 'Calvin Harris - Summer',
    matchPercentage: 92,
  ),
  User(
    name: 'Diana',
    genres: ['Rock', 'Metal'],
    playlists: [samplePlaylists[4]],
    avatarEmoji: '🤘',
    nowPlayingTrack: 'Metallica - Enter Sandman',
    matchPercentage: 45,
  ),
  User(
    name: 'Eve',
    genres: ['Classical', 'Ambient'],
    playlists: [samplePlaylists[6]],
    avatarEmoji: '🎻',
    nowPlayingTrack: 'Ludovico Einaudi - Experience',
    matchPercentage: 70,
  ),
  User(
    name: 'Frank',
    genres: ['Hip-Hop', 'R&B'],
    playlists: [samplePlaylists[0], samplePlaylists[4]],
    avatarEmoji: '🎵',
    nowPlayingTrack: 'Kendrick Lamar - HUMBLE.',
    matchPercentage: 78,
  ),
  User(
    name: 'Grace',
    genres: ['Electronic', 'House'],
    playlists: [samplePlaylists[3]],
    avatarEmoji: '💫',
    nowPlayingTrack: 'Daft Punk - Get Lucky',
    matchPercentage: 88,
  ),
];

final List<Track> sampleTracks = [
  Track(
    title: 'Ho Hey',
    artist: 'The Lumineers',
    album: 'The Lumineers',
    coverEmoji: '🪕',
  ),
  Track(
    title: 'So What',
    artist: 'Miles Davis',
    album: 'Kind of Blue',
    coverEmoji: '🎺',
  ),
  Track(
    title: 'Summer',
    artist: 'Calvin Harris',
    album: 'Motion',
    coverEmoji: '🌴',
  ),
  Track(
    title: 'Enter Sandman',
    artist: 'Metallica',
    album: 'Metallica (The Black Album)',
    coverEmoji: '⚡',
  ),
  Track(
    title: 'Experience',
    artist: 'Ludovico Einaudi',
    album: 'In a Time Lapse',
    coverEmoji: '🎹',
  ),
  Track(
    title: 'HUMBLE.',
    artist: 'Kendrick Lamar',
    album: 'DAMN.',
    coverEmoji: '🎤',
  ),
  Track(
    title: 'Get Lucky',
    artist: 'Daft Punk ft. Pharrell Williams',
    album: 'Random Access Memories',
    coverEmoji: '🤖',
  ),
  Track(
    title: 'Bohemian Rhapsody',
    artist: 'Queen',
    album: 'A Night at the Opera',
    coverEmoji: '👑',
  ),
  Track(
    title: 'Blinding Lights',
    artist: 'The Weeknd',
    album: 'After Hours',
    coverEmoji: '💫',
  ),
  Track(
    title: 'Butter',
    artist: 'BTS',
    album: 'Butter',
    coverEmoji: '🧈',
  ),
  Track(
    title: 'drivers license',
    artist: 'Olivia Rodrigo',
    album: 'SOUR',
    coverEmoji: '🚗',
  ),
  Track(
    title: 'Город под подошвой',
    artist: 'Oxxxymiron',
    album: 'Город под подошвой',
    coverEmoji: '🌃',
  ),
];
