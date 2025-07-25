import 'package:chess/chess.dart' as chess;
import 'player.dart';

// Enum for game modes
enum GameMode { online, local, ai, tournament }

// Enum for time control
enum TimeControl {
  blitz, // 3 minutes
  rapid, // 10 minutes
  classic, // 30 minutes
  custom, // Custom time
}

// Game settings class
class GameSettings {
  final GameMode mode;
  final TimeControl timeControl;
  final int? customTimeInSeconds;
  final int? aiDifficulty; // 1-5, only used in AI mode

  GameSettings({
    required this.mode,
    required this.timeControl,
    this.customTimeInSeconds,
    this.aiDifficulty,
  });

  // Get time in seconds based on time control
  int getTimeInSeconds() {
    switch (timeControl) {
      case TimeControl.blitz:
        return 3 * 60; // 3 minutes
      case TimeControl.rapid:
        return 10 * 60; // 10 minutes
      case TimeControl.classic:
        return 30 * 60; // 30 minutes
      case TimeControl.custom:
        return customTimeInSeconds ??
            5 * 60; // Default to 5 minutes if not specified
    }
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'mode': mode.toString(),
      'timeControl': timeControl.toString(),
      'customTimeInSeconds': customTimeInSeconds,
      'aiDifficulty': aiDifficulty,
    };
  }

  // Create from JSON
  factory GameSettings.fromJson(Map<String, dynamic> json) {
    return GameSettings(
      mode: GameMode.values.firstWhere(
        (e) => e.toString() == json['mode'],
        orElse: () => GameMode.local,
      ),
      timeControl: TimeControl.values.firstWhere(
        (e) => e.toString() == json['timeControl'],
        orElse: () => TimeControl.rapid,
      ),
      customTimeInSeconds: json['customTimeInSeconds'],
      aiDifficulty: json['aiDifficulty'],
    );
  }
}

// Game class
class Game {
  final String id;
  final DateTime createdAt;
  final GameSettings settings;
  final Player whitePlayer;
  final Player blackPlayer;
  final chess.Chess chessGame;
  List<String> moves;
  int? whiteTimeLeftInSeconds;
  int? blackTimeLeftInSeconds;
  String? winnerId;
  bool isDraw;

  Game({
    required this.id,
    required this.createdAt,
    required this.settings,
    required this.whitePlayer,
    required this.blackPlayer,
    required this.chessGame,
    this.moves = const [],
    this.whiteTimeLeftInSeconds,
    this.blackTimeLeftInSeconds,
    this.winnerId,
    this.isDraw = false,
  }) {
    // Initialize time if not provided
    whiteTimeLeftInSeconds ??= settings.getTimeInSeconds();
    blackTimeLeftInSeconds ??= settings.getTimeInSeconds();
  }

  // Make a move
  bool makeMove(String move) {
    if (chessGame.move(move)) {
      moves.add(move);
      return true;
    }
    return false;
  }

  // Check if game is over
  bool get isGameOver {
    return chessGame.game_over || winnerId != null || isDraw;
  }

  // Get current player's turn
  String get currentTurn {
    return chessGame.turn == chess.Color.WHITE ? 'white' : 'black';
  }

  // End game with a winner
  void setWinner(String playerId) {
    winnerId = playerId;

    // Update player stats
    final isWhiteWinner = playerId == whitePlayer.id;

    if (isWhiteWinner) {
      whitePlayer.addMatchResult(isWin: true, isDraw: false);
      blackPlayer.addMatchResult(isWin: false, isDraw: false);
    } else {
      whitePlayer.addMatchResult(isWin: false, isDraw: false);
      blackPlayer.addMatchResult(isWin: true, isDraw: false);
    }
  }

  // End game with a draw
  void setDraw() {
    isDraw = true;

    // Update player stats
    whitePlayer.addMatchResult(isWin: false, isDraw: true);
    blackPlayer.addMatchResult(isWin: false, isDraw: true);
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'settings': settings.toJson(),
      'whitePlayerId': whitePlayer.id,
      'blackPlayerId': blackPlayer.id,
      'moves': moves,
      'whiteTimeLeftInSeconds': whiteTimeLeftInSeconds,
      'blackTimeLeftInSeconds': blackTimeLeftInSeconds,
      'winnerId': winnerId,
      'isDraw': isDraw,
    };
  }
}
