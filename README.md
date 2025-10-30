# MusicBuddy 🎧

<div align="center">
  <h3>Discover Friends Through Music</h3>
  <p><i>A Flutter Web MVP for finding friends with similar musical tastes</i></p>
</div>

## Overview 🌟

MusicBuddy is a Flutter Web demo application that helps users find friends based on their musical preferences. Using a Spotify-inspired design, it displays users' music tastes, playlists, and currently playing tracks. All data is locally simulated for the MVP demo.

### Key Features

- 💿 **Library**
  - Browse your playlists collection
  - See track counts and genre suggestions
  - Spotify-inspired dark UI theme

- 👥 **People**
  - Discover users with similar music tastes
  - See match percentage based on genres
  - Add friends and start conversations
  - View what others are currently listening to
  - Filter by favorites

- 🔍 **Search**
  - Smart search across users and tracks
  - Filter by name, genre, or artist
  - Interactive track cards with play buttons
  - Real-time search results

- 💬 **Chat & Social**
  - Message users with similar tastes
  - See friend requests and likes
  - View detailed user profiles
  - Track matching percentage

## Tech Stack 💻

- **Frontend:**
  - Flutter Web
  - Material 3 Design System
  - Dart (null safety)

- **UI/UX:**
  - Spotify-inspired dark theme
  - Responsive layout
  - Interactive animations
  - Custom card components

- **Data:**
  - Local models (User, Playlist, Track)
  - Simulated friend matching
  - In-memory state management

## Project Structure 📂

```
lib/
├── main.dart          # App entry + theme
├── fake_data.dart     # Sample data
├── models/            # Data models
│   ├── user.dart
│   ├── playlist.dart
│   └── track.dart
├── screens/           # UI screens
│   ├── library_screen.dart
│   ├── people_screen.dart
│   ├── search_screen.dart
│   ├── chat_screen.dart
│   └── user_detail_screen.dart
└── widgets/          # Reusable components
    └── hover_card.dart
```

## Getting Started 🚀

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/music_buddy.git
   cd music_buddy
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run -d chrome
   ```

The app will open in your default browser, optimized for Chrome.

## Future Plans 🎯

- [ ] **Backend Integration:**
  - Spotify API for real music data
  - Firebase Auth for user accounts
  - Real-time chat functionality

- [ ] **Enhanced Features:**
  - Advanced matching algorithm
  - Shared playlists
  - Music recommendations
  - Activity feed

- [ ] **UI Improvements:**
  - Custom theme builder
  - Animated transitions
  - Mobile responsiveness
  - Localization support

## Author & Credits ✨

- **Author:** @Kairat Kubatov
- **Tools Used:**
  - GitHub Copilot
  - ChatGPT
- **Purpose:** University midterm MVP demo

## Screenshots 📸

<div align="center">
  <i>Screenshots coming soon...</i>
</div>

## License 📄

This project is created for educational purposes as part of a university midterm demonstration.

---

<div align="center">
  Made with ❤️ using Flutter Web
</div>
