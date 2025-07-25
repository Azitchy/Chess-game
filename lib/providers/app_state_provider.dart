import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/player.dart';
import '../models/settings.dart';
import '../models/game.dart';

class AppStateProvider with ChangeNotifier {
  // Current player
  Player? _currentPlayer;
  Player? get currentPlayer => _currentPlayer;

  // App settings
  AppSettings _settings = AppSettings();
  AppSettings get settings => _settings;

  // Current game
  Game? _currentGame;
  Game? get currentGame => _currentGame;

  // List of saved games
  List<Game> _savedGames = [];
  List<Game> get savedGames => _savedGames;

  // List of friends
  List<Player> _friends = [];
  List<Player> get friends => _friends;

  // Loading state
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Initialize the provider
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load settings from shared preferences
      await _loadSettings();

      // Load player data (in a real app, this would come from a backend)
      await _loadPlayerData();

      // Load saved games
      await _loadSavedGames();

      // Load friends
      await _loadFriends();
    } catch (e) {
      print('Error initializing app state: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load settings from shared preferences
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final settingsJson = prefs.getString('settings');

    if (settingsJson != null) {
      try {
        _settings = AppSettings.fromJson(
          Map<String, dynamic>.from(
            // In a real app, we would use json.decode(settingsJson)
            // For simplicity, we'll use default settings
            {},
          ),
        );
      } catch (e) {
        print('Error loading settings: $e');
        _settings = AppSettings();
      }
    }
  }

  // Save settings to shared preferences
  Future<void> saveSettings(AppSettings settings) async {
    _settings = settings;

    final prefs = await SharedPreferences.getInstance();
    // In a real app, we would use json.encode(settings.toJson())
    // For simplicity, we'll just save a placeholder
    await prefs.setString('settings', 'settings_json');

    notifyListeners();
  }

  // Update theme mode
  void updateThemeMode(bool isDarkMode) {
    _settings.isDarkMode = isDarkMode;
    notifyListeners();
    saveSettings(_settings);
  }

  // Load player data
  Future<void> _loadPlayerData() async {
    // In a real app, this would come from a backend
    // For now, create a dummy player
    _currentPlayer = Player(
      id: '1',
      username: 'ChessMaster',
      avatarUrl: null,
      countryCode: 'US',
      bio: 'Chess enthusiast',
      xp: 100,
      rankPoints: 50,
    );
  }

  // Load saved games
  Future<void> _loadSavedGames() async {
    // In a real app, this would come from a backend or local storage
    // For now, leave it empty
    _savedGames = [];
  }

  // Load friends
  Future<void> _loadFriends() async {
    // In a real app, this would come from a backend
    // For now, leave it empty
    _friends = [];
  }

  // Start a new game
  void startNewGame(GameSettings settings, Player opponent) {
    // Implementation would depend on the chess library
    // For now, just set a placeholder
    _currentGame = null;
    notifyListeners();
  }

  // End current game
  void endCurrentGame() {
    _currentGame = null;
    notifyListeners();
  }

  // Save current game
  void saveCurrentGame() {
    if (_currentGame != null) {
      _savedGames.add(_currentGame!);
      notifyListeners();
    }
  }

  // Add a friend
  void addFriend(Player friend) {
    if (!_friends.any((f) => f.id == friend.id)) {
      _friends.add(friend);
      notifyListeners();
    }
  }

  // Remove a friend
  void removeFriend(String friendId) {
    _friends.removeWhere((f) => f.id == friendId);
    notifyListeners();
  }
}
