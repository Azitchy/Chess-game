import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:chess/chess.dart' as chess;
import '../services/ai_player_service.dart';
import '../providers/app_state_provider.dart';
import '../utils/theme.dart';
import '../widgets/chess_board.dart';
import '../models/game.dart';

class GameScreen extends StatefulWidget {
  final GameSettings settings;
  final String? opponentId; // For online mode

  const GameScreen({super.key, required this.settings, this.opponentId});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late chess.Chess _chessGame;
  late AIPlayerService? _aiPlayer;
  bool _isWhiteAtBottom = true;
  List<String> _moves = [];
  int _whiteTimeInSeconds = 0;
  int _blackTimeInSeconds = 0;
  bool _isTimerRunning = false;
  String? _gameResult;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    // Initialize chess game
    _chessGame = chess.Chess();

    // Initialize AI if in AI mode
    if (widget.settings.mode == GameMode.ai) {
      _aiPlayer = AIPlayerService(
        difficultyLevel: widget.settings.aiDifficulty ?? 3,
      );
    } else {
      _aiPlayer = null;
    }

    // Initialize timers
    _whiteTimeInSeconds = widget.settings.getTimeInSeconds();
    _blackTimeInSeconds = widget.settings.getTimeInSeconds();

    // Start timer if enabled
    if (widget.settings.timeControl != TimeControl.custom) {
      _startTimer();
    }

    // If AI plays white, let AI move first
    if (widget.settings.mode == GameMode.ai &&
        _chessGame.turn == chess.Color.BLACK) {
      _makeAIMove();
    }
  }

  void _startTimer() {
    _isTimerRunning = true;
    // In a real app, we would implement a timer that decrements the time
    // For simplicity, we'll just set the flag
  }

  void _handleMove(String move) {
    setState(() {
      _moves.add(move);

      // Check for game over conditions
      if (_chessGame.in_checkmate) {
        _gameResult = _chessGame.turn == chess.Color.WHITE
            ? 'Black wins by checkmate'
            : 'White wins by checkmate';
        _isTimerRunning = false;
      } else if (_chessGame.in_draw) {
        _gameResult = 'Game drawn';
        _isTimerRunning = false;
      } else if (_chessGame.in_stalemate) {
        _gameResult = 'Game drawn by stalemate';
        _isTimerRunning = false;
      } else if (_chessGame.in_threefold_repetition) {
        _gameResult = 'Game drawn by repetition';
        _isTimerRunning = false;
      } else if (_chessGame.insufficient_material) {
        _gameResult = 'Game drawn by insufficient material';
        _isTimerRunning = false;
      }
    });

    // If in AI mode and it's now AI's turn, make AI move
    if (widget.settings.mode == GameMode.ai && _gameResult == null) {
      final isAITurn = _chessGame.turn == chess.Color.BLACK;
      if (isAITurn) {
        Future.delayed(const Duration(milliseconds: 500), _makeAIMove);
      }
    }
  }

  void _makeAIMove() {
    if (_aiPlayer == null || _gameResult != null) return;
    final aiMove = _aiPlayer!.getBestMove(_chessGame);
    if (aiMove.isNotEmpty) {
      final from = aiMove.substring(0, 2);
      final to = aiMove.substring(2, 4);
      final move = {'from': from, 'to': to};
      final moveResult = _chessGame.move(move);
      if (moveResult) {
        _handleMove('$from-$to');
      }
    }
  }

  void _handleResign() {
    setState(() {
      _gameResult = _chessGame.turn == chess.Color.WHITE
          ? 'Black wins by resignation'
          : 'White wins by resignation';
      _isTimerRunning = false;
    });
  }

  void _handleDrawOffer() {
    // In a real app, this would send a draw offer to the opponent
    // For simplicity, we'll just accept it automatically
    setState(() {
      _gameResult = 'Game drawn by agreement';
      _isTimerRunning = false;
    });
  }

  void _handleFlipBoard() {
    setState(() {
      _isWhiteAtBottom = !_isWhiteAtBottom;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final currentPlayer = appState.currentPlayer;

    // Determine player names based on game mode
    String whitePlayerName = 'White';
    String blackPlayerName = 'Black';

    if (widget.settings.mode == GameMode.local) {
      whitePlayerName = 'Player 1';
      blackPlayerName = 'Player 2';
    } else if (widget.settings.mode == GameMode.ai) {
      whitePlayerName = currentPlayer?.username ?? 'You';
      blackPlayerName = 'AI';
    } else if (widget.settings.mode == GameMode.online &&
        currentPlayer != null) {
      // In a real app, we would get the opponent's name from the server
      whitePlayerName = currentPlayer.username;
      blackPlayerName = 'Opponent';
    }

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppTheme.primaryColor, AppTheme.accentColor],
            ),
          ),
          child: Column(
            children: [
              // Top player info
              _buildPlayerInfo(
                name: _isWhiteAtBottom ? blackPlayerName : whitePlayerName,
                timeInSeconds: _isWhiteAtBottom
                    ? _blackTimeInSeconds
                    : _whiteTimeInSeconds,
                isWhite: !_isWhiteAtBottom,
                isCurrentTurn:
                    (_chessGame.turn == chess.Color.WHITE) != _isWhiteAtBottom,
              ),

              // Chess board
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ChessBoard(
                  game: _chessGame,
                  isWhiteAtBottom: _isWhiteAtBottom,
                  onMove: _handleMove,
                  isInteractive: _gameResult == null,
                ),
              ),

              // Bottom player info
              _buildPlayerInfo(
                name: _isWhiteAtBottom ? whitePlayerName : blackPlayerName,
                timeInSeconds: _isWhiteAtBottom
                    ? _whiteTimeInSeconds
                    : _blackTimeInSeconds,
                isWhite: _isWhiteAtBottom,
                isCurrentTurn:
                    (_chessGame.turn == chess.Color.WHITE) == _isWhiteAtBottom,
              ),

              // Game result
              if (_gameResult != null)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.secondaryColor,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _gameResult!,
                    style: TextStyle(
                      color: AppTheme.secondaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),

              // Game controls
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Resign button
                    _buildControlButton(
                      icon: Icons.flag,
                      label: 'Resign',
                      onPressed: _gameResult == null ? _handleResign : null,
                    ),

                    // Draw offer button
                    _buildControlButton(
                      icon: Icons.handshake,
                      label: 'Offer Draw',
                      onPressed: _gameResult == null ? _handleDrawOffer : null,
                    ),

                    // Flip board button
                    _buildControlButton(
                      icon: Icons.flip,
                      label: 'Flip Board',
                      onPressed: _handleFlipBoard,
                    ),

                    // Move list button
                    _buildControlButton(
                      icon: Icons.list,
                      label: 'Moves',
                      onPressed: () {
                        _showMovesDialog();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerInfo({
    required String name,
    required int timeInSeconds,
    required bool isWhite,
    required bool isCurrentTurn,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isCurrentTurn
          ? AppTheme.secondaryColor.withOpacity(0.2)
          : Colors.transparent,
      child: Row(
        children: [
          // Player avatar/piece
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isWhite ? Colors.white : Colors.black,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.secondaryColor, width: 2),
            ),
            child: Center(
              child: Text(
                isWhite ? '♔' : '♚',
                style: TextStyle(
                  color: isWhite ? Colors.black : Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Player name
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: Colors.white,
                fontWeight: isCurrentTurn ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
              ),
            ),
          ),

          // Timer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _formatTime(timeInSeconds),
              style: TextStyle(
                color: isCurrentTurn && _isTimerRunning
                    ? AppTheme.secondaryColor
                    : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            icon,
            color: onPressed != null
                ? AppTheme.secondaryColor
                : AppTheme.secondaryColor.withOpacity(0.5),
          ),
          onPressed: onPressed,
        ),
        Text(
          label,
          style: TextStyle(
            color: onPressed != null
                ? Colors.white
                : Colors.white.withOpacity(0.5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  String _getGameModeTitle() {
    switch (widget.settings.mode) {
      case GameMode.online:
        return 'Online Match';
      case GameMode.local:
        return 'Local 2P Mode';
      case GameMode.ai:
        return 'AI Mode (Level ${widget.settings.aiDifficulty})';
      case GameMode.tournament:
        return 'Tournament Match';
      // No default needed; all cases are covered.
    }
  }

  void _showGameSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.accentColor,
        title: const Text(
          'Game Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text(
                'Sound Effects',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Switch(
                value: true, // In a real app, this would be from settings
                onChanged: (value) {
                  // Update settings
                  Navigator.pop(context);
                },
                activeColor: AppTheme.secondaryColor,
              ),
            ),
            ListTile(
              title: const Text(
                'Highlight Valid Moves',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Switch(
                value: true, // In a real app, this would be from settings
                onChanged: (value) {
                  // Update settings
                  Navigator.pop(context);
                },
                activeColor: AppTheme.secondaryColor,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppTheme.secondaryColor),
            ),
          ),
        ],
      ),
    );
  }

  void _showMovesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.accentColor,
        title: const Text(
          'Move History',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: _moves.isEmpty
              ? const Center(
                  child: Text(
                    'No moves yet',
                    style: TextStyle(color: Colors.white),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: _moves.length,
                  itemBuilder: (context, index) {
                    final moveNumber = (index ~/ 2) + 1;
                    final isWhiteMove = index % 2 == 0;

                    if (isWhiteMove) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 30,
                              child: Text(
                                '$moveNumber.',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                _moves[index],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            if (index + 1 < _moves.length)
                              Expanded(
                                child: Text(
                                  _moves[index + 1],
                                  style: const TextStyle(color: Colors.white),
                                ),
                              )
                            else
                              const Expanded(child: SizedBox()),
                          ],
                        ),
                      );
                    }

                    return const SizedBox();
                  },
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppTheme.secondaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
