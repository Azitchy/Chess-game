import 'dart:math';
import 'package:chess/chess.dart' as chess;

class AIPlayerService {
  final Random _random = Random();
  final int difficultyLevel;
  
  AIPlayerService({this.difficultyLevel = 3});
  
  String getBestMove(chess.Chess game) {
    // Get all legal moves
    final moves = game.moves({'verbose': true});
    
    if (moves.isEmpty) {
      return '';
    }
    
    // For difficulty level 1, just make a random move
    if (difficultyLevel == 1) {
      final randomMove = moves[_random.nextInt(moves.length)];
      return '${randomMove['from']}${randomMove['to']}';
    }
    
    // For higher difficulty levels, prioritize captures and checks
    List<Map<String, dynamic>> prioritizedMoves = [];
    
    for (var move in moves) {
      int priority = 0;
      
      // Check if move is a capture
      if (move['captured'] != null) {
        priority += 2;
      }
      
      // Add some randomness based on difficulty
      priority += _random.nextInt(6 - difficultyLevel);
      
      prioritizedMoves.add({
        'move': '${move['from']}${move['to']}',
        'priority': priority,
      });
    }
    
    // Sort moves by priority (descending)
    prioritizedMoves.sort((a, b) => b['priority'].compareTo(a['priority']));
    
    // For lower difficulty levels, sometimes choose a suboptimal move
    if (difficultyLevel <= 3 && prioritizedMoves.length > 1) {
      // Chance to choose a random move from top N moves
      int topMoveCount = 6 - difficultyLevel; // 3-5 moves for levels 1-3
      if (_random.nextInt(10) < (6 - difficultyLevel)) {
        final topMoves = prioritizedMoves.take(min(topMoveCount, prioritizedMoves.length)).toList();
        return topMoves[_random.nextInt(topMoves.length)]['move'];
      }
    }
    
    // Return the highest priority move
    return prioritizedMoves.first['move'];
  }
}
