import 'achievement.dart';

class GameStats {
  final int totalGamesPlayed;
  final int totalGamesCompleted;
  final int easyCompleted;
  final int mediumCompleted;
  final int hardCompleted;
  final int expertCompleted;
  final int? bestTimeEasy;
  final int? bestTimeMedium;
  final int? bestTimeHard;
  final int? bestTimeExpert;
  final int totalPlayTimeSeconds;
  final int currentStreak;
  final int longestStreak;
  final List<Achievement> achievements;
  final List<int> recentGameScores; // Son oyunların skorları/süreleri (grafik için)

  const GameStats({
    this.totalGamesPlayed = 0,
    this.totalGamesCompleted = 0,
    this.easyCompleted = 0,
    this.mediumCompleted = 0,
    this.hardCompleted = 0,
    this.expertCompleted = 0,
    this.bestTimeEasy,
    this.bestTimeMedium,
    this.bestTimeHard,
    this.bestTimeExpert,
    this.totalPlayTimeSeconds = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.achievements = const [],
    this.recentGameScores = const [],
  });

  GameStats copyWith({
    int? totalGamesPlayed,
    int? totalGamesCompleted,
    int? easyCompleted,
    int? mediumCompleted,
    int? hardCompleted,
    int? expertCompleted,
    int? bestTimeEasy,
    int? bestTimeMedium,
    int? bestTimeHard,
    int? bestTimeExpert,
    int? totalPlayTimeSeconds,
    int? currentStreak,
    int? longestStreak,
    List<Achievement>? achievements,
    List<int>? recentGameScores,
  }) {
    return GameStats(
      totalGamesPlayed: totalGamesPlayed ?? this.totalGamesPlayed,
      totalGamesCompleted: totalGamesCompleted ?? this.totalGamesCompleted,
      easyCompleted: easyCompleted ?? this.easyCompleted,
      mediumCompleted: mediumCompleted ?? this.mediumCompleted,
      hardCompleted: hardCompleted ?? this.hardCompleted,
      expertCompleted: expertCompleted ?? this.expertCompleted,
      bestTimeEasy: bestTimeEasy ?? this.bestTimeEasy,
      bestTimeMedium: bestTimeMedium ?? this.bestTimeMedium,
      bestTimeHard: bestTimeHard ?? this.bestTimeHard,
      bestTimeExpert: bestTimeExpert ?? this.bestTimeExpert,
      totalPlayTimeSeconds: totalPlayTimeSeconds ?? this.totalPlayTimeSeconds,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      achievements: achievements ?? this.achievements,
      recentGameScores: recentGameScores ?? this.recentGameScores,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalGamesPlayed': totalGamesPlayed,
      'totalGamesCompleted': totalGamesCompleted,
      'easyCompleted': easyCompleted,
      'mediumCompleted': mediumCompleted,
      'hardCompleted': hardCompleted,
      'expertCompleted': expertCompleted,
      'bestTimeEasy': bestTimeEasy,
      'bestTimeMedium': bestTimeMedium,
      'bestTimeHard': bestTimeHard,
      'bestTimeExpert': bestTimeExpert,
      'totalPlayTimeSeconds': totalPlayTimeSeconds,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'achievements': achievements.map((e) => e.toJson()).toList(),
      'recentGameScores': recentGameScores,
    };
  }

  factory GameStats.fromJson(Map<String, dynamic> json) {
    return GameStats(
      totalGamesPlayed: json['totalGamesPlayed'] as int? ?? 0,
      totalGamesCompleted: json['totalGamesCompleted'] as int? ?? 0,
      easyCompleted: json['easyCompleted'] as int? ?? 0,
      mediumCompleted: json['mediumCompleted'] as int? ?? 0,
      hardCompleted: json['hardCompleted'] as int? ?? 0,
      expertCompleted: json['expertCompleted'] as int? ?? 0,
      bestTimeEasy: json['bestTimeEasy'] as int?,
      bestTimeMedium: json['bestTimeMedium'] as int?,
      bestTimeHard: json['bestTimeHard'] as int?,
      bestTimeExpert: json['bestTimeExpert'] as int?,
      totalPlayTimeSeconds: json['totalPlayTimeSeconds'] as int? ?? 0,
      currentStreak: json['currentStreak'] as int? ?? 0,
      longestStreak: json['longestStreak'] as int? ?? 0,
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => Achievement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      recentGameScores: (json['recentGameScores'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
    );
  }
}
