import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../utils/theme.dart';
import '../models/player.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final player = appState.currentPlayer;

    if (player == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          backgroundColor: AppTheme.primaryColor,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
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
              // Profile header
              _buildProfileHeader(player),

              // Stats section
              _buildStatsSection(player),

              // Achievements section
              _buildAchievementsSection(player),

              // Match history section
              _buildMatchHistorySection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(Player player) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 50,
            backgroundColor: AppTheme.secondaryColor,
            child: Text(
              player.username.substring(0, 1),
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Username
          Text(
            player.username,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Rank
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: _getRankColor(player.rankTier),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              player.rankTier,
              style: TextStyle(
                color:
                    player.rankTier == 'Gold' ||
                        player.rankTier == 'Silver' ||
                        player.rankTier == 'Bronze'
                    ? AppTheme.primaryColor
                    : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Bio
          if (player.bio != null)
            Text(
              player.bio!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 16,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(Player player) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.secondaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Stats',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Stats grid
          Row(
            children: [
              _buildStatItem(
                label: 'XP',
                value: player.xp.toString(),
                icon: Icons.star,
              ),
              _buildStatItem(
                label: 'Rank Points',
                value: player.rankPoints.toString(),
                icon: Icons.emoji_events,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatItem(
                label: 'Matches',
                value: player.matchesPlayed.toString(),
                icon: Icons.sports_esports,
              ),
              _buildStatItem(
                label: 'Win Rate',
                value: '${player.winRate.toStringAsFixed(1)}%',
                icon: Icons.trending_up,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatItem(
                label: 'Wins',
                value: player.wins.toString(),
                icon: Icons.check_circle,
                color: Colors.green,
              ),
              _buildStatItem(
                label: 'Losses',
                value: player.losses.toString(),
                icon: Icons.cancel,
                color: Colors.red,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatItem(
                label: 'Draws',
                value: player.draws.toString(),
                icon: Icons.remove_circle,
                color: Colors.orange,
              ),
              _buildStatItem(
                label: 'Puzzle Level',
                value: player.puzzleMasteryLevel.toString(),
                icon: Icons.extension,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required IconData icon,
    Color? color,
  }) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: color ?? AppTheme.secondaryColor, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(Player player) {
    // For demo, we'll add some placeholder achievements
    final achievements = [
      {'name': 'First Win', 'icon': Icons.emoji_events, 'color': Colors.amber},
      {'name': 'Checkmate Master', 'icon': Icons.flash_on, 'color': Colors.red},
      {'name': 'Puzzle Solver', 'icon': Icons.extension, 'color': Colors.blue},
      {
        'name': 'Tournament Winner',
        'icon': Icons.military_tech,
        'color': Colors.purple,
      },
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.secondaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Achievements',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Achievements list
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: achievements.map((achievement) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: (achievement['color'] as Color).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: (achievement['color'] as Color).withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      achievement['icon'] as IconData,
                      color: achievement['color'] as Color,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      achievement['name'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchHistorySection() {
    // Placeholder match history
    final matches = [
      {
        'opponent': 'GrandMaster42',
        'result': 'Win',
        'date': '2 hours ago',
        'score': '+15',
      },
      {
        'opponent': 'ChessWizard',
        'result': 'Loss',
        'date': 'Yesterday',
        'score': '+5',
      },
      {
        'opponent': 'QueenSlayer',
        'result': 'Win',
        'date': '3 days ago',
        'score': '+15',
      },
      {
        'opponent': 'KnightRider',
        'result': 'Draw',
        'date': '1 week ago',
        'score': '+5',
      },
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.secondaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Matches',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Match history list
          ...matches.map((match) {
            final Color resultColor = match['result'] == 'Win'
                ? Colors.green
                : match['result'] == 'Loss'
                ? Colors.red
                : Colors.orange;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  // Result indicator
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: resultColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Match details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'vs ${match['opponent']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${match['date']}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Result
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: resultColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      match['result'] as String,
                      style: TextStyle(
                        color: resultColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Points
                  Text(
                    match['score'] as String,
                    style: TextStyle(
                      color: AppTheme.secondaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),

          // View all button
          Center(
            child: TextButton(
              onPressed: () {
                // Not implemented
              },
              child: Text(
                'View All Matches',
                style: TextStyle(
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRankColor(String rank) {
    switch (rank) {
      case 'Bronze':
        return AppTheme.bronzeColor;
      case 'Silver':
        return AppTheme.silverColor;
      case 'Gold':
        return AppTheme.goldColor;
      case 'Platinum':
        return AppTheme.platinumColor;
      case 'Diamond':
        return AppTheme.diamondColor;
      case 'Grandmaster':
        return AppTheme.grandmasterColor;
      default:
        return AppTheme.bronzeColor;
    }
  }
}
