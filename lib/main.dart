import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'fake_data.dart';
import 'screens/library_screen.dart';
import 'screens/people_screen.dart';
import 'screens/search_screen.dart';

void main() {
  runApp(const MusicBuddyApp());
}

class MusicBuddyApp extends StatelessWidget {
  const MusicBuddyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Spotify-inspired theme colors
    final spotifyGreen = const Color(0xFF1DB954);
    final darkScheme = ColorScheme.dark(
      primary: spotifyGreen,
      onPrimary: Colors.black,
      secondary: spotifyGreen,
      onSecondary: Colors.black,
      background: Colors.black,
      onBackground: Colors.white,
      surface: const Color(0xFF121212),
      onSurface: Colors.white,
      surfaceVariant: const Color(0xFF242424),
      onSurfaceVariant: Colors.white.withOpacity(0.9),
      primaryContainer: spotifyGreen.withOpacity(0.8),
      onPrimaryContainer: Colors.black,
      secondaryContainer: const Color(0xFF333333),
      onSecondaryContainer: Colors.white,
    );

    return MaterialApp(
      title: 'Music Buddy',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: spotifyGreen,
            foregroundColor: Colors.black,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
        cardTheme: CardThemeData(
          color: darkScheme.surfaceVariant,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: darkScheme.surfaceVariant,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: darkScheme.surfaceVariant,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          labelStyle: TextStyle(color: darkScheme.onSurfaceVariant),
        ),
        tabBarTheme: TabBarThemeData(
          labelColor: spotifyGreen,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(color: spotifyGreen, width: 2),
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: spotifyGreen,
          unselectedItemColor: Colors.white.withOpacity(0.7),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

// Backwards-compatible alias for tests or tooling expecting `MyApp`.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => const MusicBuddyApp();
}

class HomeShell extends StatefulWidget {
  const HomeShell({Key? key}) : super(key: key);

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _onNavTap(int idx) => setState(() => _selectedIndex = idx);

  @override
  Widget build(BuildContext context) {
    final screens = [
      LibraryScreen(playlists: samplePlaylists),
      PeopleScreen(users: sampleUsers),
      SearchScreen(users: sampleUsers),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Music Buddy')),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: 'Библиотека'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Люди'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Поиск'),
        ],
      ),
    );
  }
}
