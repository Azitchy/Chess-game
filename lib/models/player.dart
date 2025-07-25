class Player {
  final String id;
  final String username;
  final String? avatarUrl;
  final String? countryCode;
  final String? bio;
  int xp;
  int rankPoints;
  int matchesPlayed;
  int wins;
  int draws;
  int losses;
  List<String> achievements;
  int puzzleMasteryLevel;
  List<String> savedGameIds;

  Player({
    required this.id,
    required this.username,
    this.avatarUrl,
    this.countryCode,
    this.bio,
    this.xp = 0,
    this.rankPoints = 0,
    this.matchesPlayed = 0,
    this.wins = 0,
    this.draws = 0,
    this.losses = 0,
    this.achievements = const [],
    this.puzzleMasteryLevel = 0,
    this.savedGameIds = const [],
  });

  // Calculate win rate
  double get winRate {
    if (matchesPlayed == 0) return 0.0;
    return (wins / matchesPlayed) * 100;
  }

  // Get player rank tier based on rank points
  String get rankTier {
    if (rankPoints < 100) return 'Bronze';
    if (rankPoints < 300) return 'Silver';
    if (rankPoints < 600) return 'Gold';
    if (rankPoints < 1000) return 'Platinum';
    if (rankPoints < 1500) return 'Diamond';
    return 'Grandmaster';
  }

  // Add XP and rank points after a match
  void addMatchResult({required bool isWin, required bool isDraw}) {
    matchesPlayed++;

    if (isWin) {
      wins++;
      xp += 25;
      rankPoints += 15;
    } else if (isDraw) {
      draws++;
      xp += 10;
      rankPoints += 5;
    } else {
      losses++;
      xp += 5;
    }
  }

  // Add achievement
  void addAchievement(String achievement) {
    if (!achievements.contains(achievement)) {
      achievements.add(achievement);
    }
  }

  // Save game
  void saveGame(String gameId) {
    if (!savedGameIds.contains(gameId)) {
      savedGameIds.add(gameId);
    }
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'avatarUrl': avatarUrl,
      'countryCode': countryCode,
      'bio': bio,
      'xp': xp,
      'rankPoints': rankPoints,
      'matchesPlayed': matchesPlayed,
      'wins': wins,
      'draws': draws,
      'losses': losses,
      'achievements': achievements,
      'puzzleMasteryLevel': puzzleMasteryLevel,
      'savedGameIds': savedGameIds,
    };
  }

  // Create from JSON
  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      username: json['username'],
      avatarUrl: json['avatarUrl'],
      countryCode: json['countryCode'],
      bio: json['bio'],
      xp: json['xp'] ?? 0,
      rankPoints: json['rankPoints'] ?? 0,
      matchesPlayed: json['matchesPlayed'] ?? 0,
      wins: json['wins'] ?? 0,
      draws: json['draws'] ?? 0,
      losses: json['losses'] ?? 0,
      achievements: List<String>.from(json['achievements'] ?? []),
      puzzleMasteryLevel: json['puzzleMasteryLevel'] ?? 0,
      savedGameIds: List<String>.from(json['savedGameIds'] ?? []),
    );
  }
}
