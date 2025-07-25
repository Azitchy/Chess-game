import 'package:flutter/material.dart';
import '../utils/theme.dart';
import '../models/game.dart';
import 'game_screen.dart';

class GameModeScreen extends StatelessWidget {
  const GameModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Game Mode'),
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Play Mode',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Online mode
              _buildModeCard(
                context: context,
                title: 'Online 1v1 Match',
                description: 'Battle real players around the globe',
                icon: Icons.public,
                mode: GameMode.online,
              ),

              // Local mode
              _buildModeCard(
                context: context,
                title: 'Local 2P Mode',
                description: 'Play with a friend on the same device',
                icon: Icons.people,
                mode: GameMode.local,
              ),

              // AI mode
              _buildModeCard(
                context: context,
                title: 'AI Mode',
                description: 'Train against a powerful AI engine',
                icon: Icons.smart_toy,
                mode: GameMode.ai,
              ),

              // Tournament mode
              _buildModeCard(
                context: context,
                title: 'Tournament Mode',
                description: 'Join seasonal tournaments and win rewards',
                icon: Icons.emoji_events,
                mode: GameMode.tournament,
              ),

              const SizedBox(height: 24),
              const Text(
                'Time Control',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Time controls
              Row(
                children: [
                  _buildTimeControlButton(
                    context: context,
                    title: 'Blitz',
                    time: '3 min',
                    timeControl: TimeControl.blitz,
                  ),
                  _buildTimeControlButton(
                    context: context,
                    title: 'Rapid',
                    time: '10 min',
                    timeControl: TimeControl.rapid,
                  ),
                  _buildTimeControlButton(
                    context: context,
                    title: 'Classic',
                    time: '30 min',
                    timeControl: TimeControl.classic,
                  ),
                  _buildTimeControlButton(
                    context: context,
                    title: 'Custom',
                    time: 'Set time',
                    timeControl: TimeControl.custom,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeCard({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    required GameMode mode,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: AppTheme.secondaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          // Create game settings
          final gameSettings = GameSettings(
            mode: mode,
            timeControl: TimeControl.rapid, // Default time control
            aiDifficulty: mode == GameMode.ai
                ? 3
                : null, // Default AI difficulty
          );

          // Navigate to game screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GameScreen(settings: gameSettings),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppTheme.secondaryColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppTheme.secondaryColor, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withOpacity(0.5),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeControlButton({
    required BuildContext context,
    required String title,
    required String time,
    required TimeControl timeControl,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          // Create game settings with selected time control
          final gameSettings = GameSettings(
            mode: GameMode.local, // Default mode
            timeControl: timeControl,
          );

          // Navigate to game screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GameScreen(settings: gameSettings),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppTheme.secondaryColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
