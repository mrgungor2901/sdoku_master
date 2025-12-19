import 'package:flutter/material.dart';

enum AchievementType {
  firstWin,
  flawless,
  speedDemon,
  streakMaster,
  expertSolver,
}

class Achievement {
  final String id;
  final AchievementType type;
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  const Achievement({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  Achievement copyWith({
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id,
      type: type,
      title: title,
      description: description,
      icon: icon,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.index,
      'isUnlocked': isUnlocked,
      'unlockedAt': unlockedAt?.toIso8601String(),
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    final typeIndex = json['type'] as int;
    final type = AchievementType.values[typeIndex];
    final base = _getAchievementBase(type);

    return base.copyWith(
      isUnlocked: json['isUnlocked'] as bool,
      unlockedAt: json['unlockedAt'] != null 
          ? DateTime.parse(json['unlockedAt'] as String) 
          : null,
    );
  }

  static Achievement _getAchievementBase(AchievementType type) {
    switch (type) {
      case AchievementType.firstWin:
        return const Achievement(
          id: 'first_win',
          type: AchievementType.firstWin,
          title: 'İlk Galibiyet',
          description: 'İlk Sudoku oyununu tamamla',
          icon: Icons.emoji_events,
        );
      case AchievementType.flawless:
        return const Achievement(
          id: 'flawless',
          type: AchievementType.flawless,
          title: 'Hatasız Oyun',
          description: 'Hiç hata yapmadan bir oyun tamamla',
          icon: Icons.check_circle,
        );
      case AchievementType.speedDemon:
        return const Achievement(
          id: 'speed_demon',
          type: AchievementType.speedDemon,
          title: 'Hız Canavarı',
          description: 'Bir oyunu 2 dakikanın altında tamamla',
          icon: Icons.speed,
        );
      case AchievementType.streakMaster:
        return const Achievement(
          id: 'streak_master',
          type: AchievementType.streakMaster,
          title: 'Seri Katil',
          description: '3 gün üst üste oyun oyna',
          icon: Icons.local_fire_department,
        );
      case AchievementType.expertSolver:
        return const Achievement(
          id: 'expert_solver',
          type: AchievementType.expertSolver,
          title: 'Uzman Çözücü',
          description: 'Uzman zorluk seviyesinde bir oyun tamamla',
          icon: Icons.psychology,
        );
    }
  }

  static List<Achievement> get initialAchievements => 
      AchievementType.values.map(_getAchievementBase).toList();
}
