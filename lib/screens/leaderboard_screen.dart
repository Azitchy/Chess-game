import 'package:flutter/material.dart';
import '../utils/theme.dart';
import '../models/player.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: AppTheme.primaryColor,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.secondaryColor,
          labelColor: AppTheme.secondaryColor,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          tabs: const [
            Tab(text: 'Global'),
            Tab(text: 'Regional'),
            Tab(text: 'Friends'),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryColor, AppTheme.accentColor],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildLeaderboardTab('Global'),
            _buildLeaderboardTab('Regional'),
            _buildLeaderboardTab('Friends'),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardTab(String type) {
    // Generate mock data for the leaderboard
    final List<Player> players = _generateMockPlayers(type);

    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Expanded(
                flex: 1,
                child: Text(
                  'Rank',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Expanded(
                flex: 3,
                child: Text(
                  'Player',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  type == 'Friends' ? 'Win Rate' : 'Points',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),

        // Divider
        Divider(color: Colors.white.withOpacity(0.2), height: 1),

        // List of players
        Expanded(
          child: ListView.builder(
            itemCount: players.length,
            itemBuilder: (context, index) {
              final player = players[index];
              final isTopThree = index < 3;

              return Container(
                decoration: BoxDecoration(
                  color: index % 2 == 0
                      ? Colors.white.withOpacity(0.05)
                      : Colors.transparent,
                  border: index == 0
                      ? Border(
                          left: BorderSide(color: AppTheme.goldColor, width: 4),
                        )
                      : index == 1
                      ? Border(
                          left: BorderSide(
                            color: AppTheme.silverColor,
                            width: 4,
                          ),
                        )
                      : index == 2
                      ? Border(
                          left: BorderSide(
                            color: AppTheme.bronzeColor,
                            width: 4,
                          ),
                        )
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12.0,
                    horizontal: 16.0,
                  ),
                  child: Row(
                    children: [
                      // Rank
                      Expanded(
                        flex: 1,
                        child: isTopThree
                            ? Icon(
                                Icons.emoji_events,
                                color: index == 0
                                    ? AppTheme.goldColor
                                    : index == 1
                                    ? AppTheme.silverColor
                                    : AppTheme.bronzeColor,
                                size: 24,
                              )
                            : Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),

                      // Player info
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: _getRankColor(player.rankTier),
                              child: Text(
                                player.username.substring(0, 1),
                                style: TextStyle(
                                  color: _isMetallicColor(player.rankTier)
                                      ? AppTheme.primaryColor
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  player.username,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  player.rankTier,
                                  style: TextStyle(
                                    color: _getRankColor(player.rankTier),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Points or win rate
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.secondaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppTheme.secondaryColor.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              type == 'Friends'
                                  ? '${player.winRate.toStringAsFixed(1)}%'
                                  : '${player.rankPoints} pts',
                              style: TextStyle(
                                color: AppTheme.secondaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Player> _generateMockPlayers(String type) {
    // Generate different mock data based on the tab type
    final List<Player> players = [];

    final rankTiers = [
      'Grandmaster',
      'Diamond',
      'Platinum',
      'Gold',
      'Silver',
      'Bronze',
    ];

    final int count = type == 'Friends' ? 5 : 20;

    for (int i = 0; i < count; i++) {
      final rankTier = i < 3
          ? rankTiers[i]
          : i < 8
          ? rankTiers[3]
          : i < 14
          ? rankTiers[4]
          : rankTiers[5];

      final player = Player(
        id: 'player_$i',
        username: type == 'Global'
            ? 'GlobalMaster${i + 1}'
            : type == 'Regional'
            ? 'RegionalPro${i + 1}'
            : 'Friend${i + 1}',
        xp: 1000 - (i * 40),
        rankPoints: 1500 - (i * 70),
        matchesPlayed: 100 - (i * 3),
        wins: (60 - (i * 2)).clamp(0, 100),
        draws: 10,
        losses: (30 + (i * 2)).clamp(0, 100),
      );

      players.add(player);
    }

    return players;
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

  bool _isMetallicColor(String rank) {
    return rank == 'Gold' || rank == 'Silver' || rank == 'Bronze';
  }
}
