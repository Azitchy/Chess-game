import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess/chess.dart' as chess;
import '../providers/app_state_provider.dart';
import '../utils/theme.dart';
import '../widgets/chess_board.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({super.key});

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  late chess.Chess _chessGame;
  bool _isWhiteAtBottom = true;
  String? _puzzleResult;
  int _puzzleRating = 1200; // Difficulty rating
  String _puzzleTitle = 'Daily Puzzle Challenge';
  String _puzzleDescription = 'Find the best move for White';
  bool _showHint = false;
  String _hint = 'Look for a tactical opportunity...';

  // In a real app, these would come from a puzzle database
  final String _initialPosition =
      'r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq - 0 1';
  final List<String> _solution = ['f3e5', 'd8h4', 'e1f1', 'h4e4', 'c4e2'];

  @override
  void initState() {
    super.initState();
    _initializePuzzle();
  }

  void _initializePuzzle() {
    // Initialize chess game with the puzzle position
    _chessGame = chess.Chess();
    _chessGame.load(_initialPosition);
  }

  void _handleMove(String move) {
    // Check if the move matches the expected solution
    final expectedMove = _solution[0];
    final moveFrom = move.split('-')[0];
    final moveTo = move.split('-')[1];
    final userMove = '$moveFrom$moveTo';

    if (userMove == expectedMove) {
      // Correct move
      setState(() {
        // Remove the first move from the solution
        _solution.removeAt(0);

        if (_solution.isEmpty) {
          // Puzzle completed
          _puzzleResult = 'Puzzle Solved!';
          _updatePlayerStats(true);
        } else {
          // Make the opponent's move
          final opponentMove = _solution.removeAt(0);
          final from = opponentMove.substring(0, 2);
          final to = opponentMove.substring(2, 4);
          _chessGame.move({'from': from, 'to': to});

          if (_solution.isEmpty) {
            // Puzzle completed
            _puzzleResult = 'Puzzle Solved!';
            _updatePlayerStats(true);
          }
        }
      });
    } else {
      // Incorrect move
      setState(() {
        _puzzleResult = 'Incorrect Move';
        _updatePlayerStats(false);
      });
    }
  }

  void _updatePlayerStats(bool solved) {
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    final player = appState.currentPlayer;

    if (player != null) {
      // In a real app, we would update the player's puzzle stats
      if (solved) {
        // Increase puzzle mastery level
        player.puzzleMasteryLevel += 1;

        // Add achievement if applicable
        if (player.puzzleMasteryLevel >= 10) {
          player.addAchievement('Puzzle Master');
        }
      }
    }
  }

  void _resetPuzzle() {
    setState(() {
      _initializePuzzle();
      _puzzleResult = null;
      _showHint = false;
    });
  }

  void _showHintDialog() {
    setState(() {
      _showHint = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Puzzle'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryColor, AppTheme.accentColor],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Puzzle info
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      _puzzleTitle,
                      style: TextStyle(
                        color: AppTheme.secondaryColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _puzzleDescription,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Rating: $_puzzleRating',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                _chessGame.turn == chess.Color.WHITE
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _chessGame.turn == chess.Color.WHITE
                                    ? 'White to Move'
                                    : 'Black to Move',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Chess board
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ChessBoard(
                  game: _chessGame,
                  isWhiteAtBottom: _isWhiteAtBottom,
                  onMove: _puzzleResult == null ? _handleMove : null,
                  isInteractive: _puzzleResult == null,
                ),
              ),

              // Hint
              if (_showHint)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.secondaryColor.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.lightbulb, color: AppTheme.secondaryColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _hint,
                          style: const TextStyle(
                            color: Colors.white,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Puzzle result
              if (_puzzleResult != null)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: _puzzleResult == 'Puzzle Solved!'
                        ? Colors.green.withOpacity(0.2)
                        : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _puzzleResult == 'Puzzle Solved!'
                          ? Colors.green
                          : Colors.red,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _puzzleResult == 'Puzzle Solved!'
                            ? Icons.check_circle
                            : Icons.cancel,
                        color: _puzzleResult == 'Puzzle Solved!'
                            ? Colors.green
                            : Colors.red,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _puzzleResult!,
                        style: TextStyle(
                          color: _puzzleResult == 'Puzzle Solved!'
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),

              // Action buttons
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Hint button
                    ElevatedButton.icon(
                      onPressed: _puzzleResult == null && !_showHint
                          ? _showHintDialog
                          : null,
                      icon: const Icon(Icons.lightbulb),
                      label: const Text('Hint'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondaryColor,
                        foregroundColor: AppTheme.primaryColor,
                      ),
                    ),

                    // Reset button
                    ElevatedButton.icon(
                      onPressed: _resetPuzzle,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondaryColor,
                        foregroundColor: AppTheme.primaryColor,
                      ),
                    ),

                    // Next puzzle button
                    ElevatedButton.icon(
                      onPressed: _puzzleResult == 'Puzzle Solved!'
                          ? () {
                              // In a real app, this would load the next puzzle
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Next puzzle coming soon!'),
                                ),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondaryColor,
                        foregroundColor: AppTheme.primaryColor,
                      ),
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
}
