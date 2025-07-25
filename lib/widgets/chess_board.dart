import 'package:flutter/material.dart';
import 'package:chess/chess.dart' as chess;
import '../utils/theme.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChessBoard extends StatefulWidget {
  final chess.Chess game;
  final bool isWhiteAtBottom;
  final Function(String)? onMove;
  final bool isInteractive;

  const ChessBoard({
    super.key,
    required this.game,
    this.isWhiteAtBottom = true,
    this.onMove,
    this.isInteractive = true,
  });

  @override
  State<ChessBoard> createState() => _ChessBoardState();
}

class _ChessBoardState extends State<ChessBoard> {
  Widget _buildPieceImage(chess.Piece piece) {
    final isWhite = piece.color == chess.Color.WHITE;
    final type = piece.type;
    String assetName = '';
    switch (type) {
      case chess.PieceType.PAWN:
        assetName = isWhite ? 'white_pawn' : 'black_pawn';
        break;
      case chess.PieceType.KNIGHT:
        assetName = isWhite ? 'white_knight' : 'black_knight';
        break;
      case chess.PieceType.BISHOP:
        assetName = isWhite ? 'white_bishop' : 'black_bishop';
        break;
      case chess.PieceType.ROOK:
        assetName = isWhite ? 'white_rook' : 'black_rook';
        break;
      case chess.PieceType.QUEEN:
        assetName = isWhite ? 'white_queen' : 'black_queen';
        break;
      case chess.PieceType.KING:
        assetName = isWhite ? 'white_king' : 'black_king';
        break;
      default:
        assetName = '';
    }
    if (assetName.isEmpty) return const SizedBox.shrink();
    final svgPath = 'assets/pieces/$assetName.svg';
    final pngPath = 'assets/pieces/$assetName.png';
    return FutureBuilder(
      future: _assetExists(svgPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.data == true) {
          return SvgPicture.asset(
            svgPath,
            width: 40,
            height: 40,
            fit: BoxFit.contain,
            placeholderBuilder: (context) => const SizedBox.shrink(),
          );
        } else if (snapshot.connectionState == ConnectionState.done &&
            snapshot.data == false) {
          return Image.asset(
            pngPath,
            width: 40,
            height: 40,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Future<bool> _assetExists(String assetPath) async {
    try {
      await DefaultAssetBundle.of(context).load(assetPath);
      return true;
    } catch (_) {
      return false;
    }
  }

  String? _selectedSquare;
  List<String> _validMoves = [];
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.secondaryColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 8,
          ),
          itemCount: 64,
          itemBuilder: (context, index) {
            final row = widget.isWhiteAtBottom ? 7 - (index ~/ 8) : index ~/ 8;
            final col = widget.isWhiteAtBottom ? index % 8 : 7 - (index % 8);
            final isLightSquare = (row + col) % 2 == 0;
            final squareColor = isLightSquare
                ? const Color(0xFFF7E6B2) // light yellow
                : const Color(0xFFB97A56); // brown
            final squareNotation = _getSquareNotation(row, col);
            final piece = widget.game.get(squareNotation);
            final isSelected = _selectedSquare == squareNotation;
            final isValidMove = _validMoves.contains(squareNotation);
            return GestureDetector(
              onTap: widget.isInteractive
                  ? () => _handleSquareTap(squareNotation)
                  : null,
              child: Container(
                color: isSelected
                    ? Colors.blue.withOpacity(0.3)
                    : isValidMove
                    ? Colors.green.withOpacity(0.2)
                    : squareColor,
                child: Stack(
                  children: [
                    // Piece
                    if (piece != null) Center(child: _buildPieceImage(piece)),
                    // Row labels (a-h) on the bottom row
                    if (row == 0)
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Text(
                          String.fromCharCode('a'.codeUnitAt(0) + col),
                          style: TextStyle(
                            color: isLightSquare
                                ? const Color(0xFFB97A56)
                                : const Color(0xFFF7E6B2),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    // Column labels (1-8) on the leftmost column
                    if (col == 0)
                      Positioned(
                        left: 2,
                        top: 2,
                        child: Text(
                          '${row + 1}',
                          style: TextStyle(
                            color: isLightSquare
                                ? const Color(0xFFB97A56)
                                : const Color(0xFFF7E6B2),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    // Valid move indicator
                    if (isValidMove && piece == null)
                      Center(
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    // Capture indicator
                    if (isValidMove && piece != null)
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red, width: 2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _getSquareNotation(int row, int col) {
    final file = String.fromCharCode('a'.codeUnitAt(0) + col);
    final rank = row + 1;
    return '$file$rank';
  }

  void _handleSquareTap(String square) {
    // If it's not the player's turn, do nothing
    final currentTurn = widget.game.turn;

    if (_selectedSquare == null) {
      // No square selected yet, check if the tapped square has a piece of the current player
      final piece = widget.game.get(square);
      if (piece != null && piece.color == currentTurn) {
        // Select this square and show valid moves
        setState(() {
          _selectedSquare = square;
          _validMoves = _getValidMovesForPiece(square);
        });
      }
    } else {
      // A square is already selected
      if (square == _selectedSquare) {
        // Tapped the same square, deselect it
        setState(() {
          _selectedSquare = null;
          _validMoves = [];
        });
      } else if (_validMoves.contains(square)) {
        // Tapped a valid move square, make the move
        final move = {'from': _selectedSquare, 'to': square};
        final moveResult = widget.game.move(move);

        if (moveResult) {
          // Move was successful
          if (widget.onMove != null) {
            // Pass the move in algebraic notation (e.g., 'e4', 'Nf3')
            widget.onMove!('${_selectedSquare}-${square}');
          }

          setState(() {
            _selectedSquare = null;
            _validMoves = [];
          });
        }
      } else {
        // Tapped an invalid square, check if it has a piece of the current player
        final piece = widget.game.get(square);
        if (piece != null && piece.color == currentTurn) {
          // Select this new square
          setState(() {
            _selectedSquare = square;
            _validMoves = _getValidMovesForPiece(square);
          });
        } else {
          // Deselect the current square
          setState(() {
            _selectedSquare = null;
            _validMoves = [];
          });
        }
      }
    }
  }

  List<String> _getValidMovesForPiece(String square) {
    final moves = widget.game.moves({'square': square, 'verbose': true});
    return moves.map<String>((move) => move['to']).toList();
  }
}
