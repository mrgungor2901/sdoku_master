import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/game_stats.dart';
import '../../domain/models/achievement.dart';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';

class StatisticsRepository {
  static const String _statsKey = 'game_statistics';

  /// İstatistikleri yükle
  Future<GameStats> loadStats() async {
    final prefs = await SharedPreferences.getInstance();
    final statsJson = prefs.getString(_statsKey);
    
    if (statsJson == null) {
      return const GameStats();
    }
    
    try {
      final statsMap = jsonDecode(statsJson) as Map<String, dynamic>;
      return GameStats.fromJson(statsMap);
    } catch (e) {
      return const GameStats();
    }
  }

  /// İstatistikleri kaydet
  Future<void> saveStats(GameStats stats) async {
    final prefs = await SharedPreferences.getInstance();
    final statsJson = jsonEncode(stats.toJson());
    await prefs.setString(_statsKey, statsJson);
  }

  /// Oyun tamamlandığında istatistikleri güncelle
  Future<void> recordGameCompleted({
    required Difficulty difficulty,
    required int timeSeconds,
    required int mistakes,
  }) async {
    var stats = await loadStats();
    
    // Eğer achievements listesi boşsa (ilk yükleme veya eski versiyon), başlat
    if (stats.achievements.isEmpty) {
      stats = stats.copyWith(achievements: Achievement.initialAchievements);
    }
    
    // Tamamlanan oyun sayısını artır
    final newTotalCompleted = stats.totalGamesCompleted + 1;
    
    // Zorluk bazlı sayacı artır
    int newEasy = stats.easyCompleted;
    int newMedium = stats.mediumCompleted;
    int newHard = stats.hardCompleted;
    int newExpert = stats.expertCompleted;
    
    // En iyi süreleri güncelle
    int? newBestTimeEasy = stats.bestTimeEasy;
    int? newBestTimeMedium = stats.bestTimeMedium;
    int? newBestTimeHard = stats.bestTimeHard;
    int? newBestTimeExpert = stats.bestTimeExpert;
    
    switch (difficulty) {
      case Difficulty.easy:
        newEasy++;
        if (newBestTimeEasy == null || timeSeconds < newBestTimeEasy) {
          newBestTimeEasy = timeSeconds;
        }
        break;
      case Difficulty.medium:
        newMedium++;
        if (newBestTimeMedium == null || timeSeconds < newBestTimeMedium) {
          newBestTimeMedium = timeSeconds;
        }
        break;
      case Difficulty.hard:
        newHard++;
        if (newBestTimeHard == null || timeSeconds < newBestTimeHard) {
          newBestTimeHard = timeSeconds;
        }
        break;
      case Difficulty.expert:
        newExpert++;
        if (newBestTimeExpert == null || timeSeconds < newBestTimeExpert) {
          newBestTimeExpert = timeSeconds;
        }
        break;
    }
    
    // Streak güncelle
    final newCurrentStreak = stats.currentStreak + 1;
    final newLongestStreak = newCurrentStreak > stats.longestStreak 
        ? newCurrentStreak 
        : stats.longestStreak;
    
    // Toplam oyun süresi
    final newTotalPlayTime = stats.totalPlayTimeSeconds + timeSeconds;
    
    final updatedStats = stats.copyWith(
      totalGamesCompleted: newTotalCompleted,
      totalGamesPlayed: stats.totalGamesPlayed + 1,
      easyCompleted: newEasy,
      mediumCompleted: newMedium,
      hardCompleted: newHard,
      expertCompleted: newExpert,
      bestTimeEasy: newBestTimeEasy,
      bestTimeMedium: newBestTimeMedium,
      bestTimeHard: newBestTimeHard,
      bestTimeExpert: newBestTimeExpert,
      currentStreak: newCurrentStreak,
      longestStreak: newLongestStreak,
      totalPlayTimeSeconds: newTotalPlayTime,
    );

    // Başarımları Kontrol Et
    final updatedAchievements = _checkAchievements(
      stats: updatedStats,
      difficulty: difficulty,
      timeSeconds: timeSeconds,
      mistakes: mistakes,
    );

    final finalStats = updatedStats.copyWith(
      achievements: updatedAchievements,
      recentGameScores: [...stats.recentGameScores, timeSeconds], // Son oyun süresini ekle
    );
    
    await saveStats(finalStats);
  }

  List<Achievement> _checkAchievements({
    required GameStats stats,
    required Difficulty difficulty,
    required int timeSeconds,
    required int mistakes,
  }) {
    return stats.achievements.map((achievement) {
      if (achievement.isUnlocked) return achievement;

      bool unlocked = false;
      switch (achievement.type) {
        case AchievementType.firstWin:
          unlocked = true; // Zaten oyun tamamlandı metodundayız
          break;
        case AchievementType.flawless:
          unlocked = mistakes == 0;
          break;
        case AchievementType.speedDemon:
          unlocked = timeSeconds < 120; // 2 dakika
          break;
        case AchievementType.streakMaster:
          // Basit mantık: 3 oyun üst üste oynamış gibi (gerçek tarih kontrolü daha karmaşık olur)
          // Şimdilik currentStreak >= 3 diyelim
          unlocked = stats.currentStreak >= 3;
          break;
        case AchievementType.expertSolver:
          unlocked = difficulty == Difficulty.expert;
          break;
      }

      if (unlocked) {
        return achievement.copyWith(
          isUnlocked: true,
          unlockedAt: DateTime.now(),
        );
      }
      return achievement;
    }).toList();
  }

  /// Yeni oyun başladığında sayacı artır
  Future<void> recordGameStarted() async {
    final stats = await loadStats();
    final updatedStats = stats.copyWith(
      totalGamesPlayed: stats.totalGamesPlayed + 1,
    );
    await saveStats(updatedStats);
  }

  /// İstatistikleri sıfırla
  Future<void> resetStats() async {
    await saveStats(const GameStats());
  }
}
