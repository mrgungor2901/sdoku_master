import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../data/repositories/statistics_repository.dart';
import '../../domain/models/game_stats.dart';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';

final statisticsRepositoryProvider = Provider<StatisticsRepository>((ref) {
  return StatisticsRepository();
});

class Statistics extends AsyncNotifier<GameStats> {
  @override
  Future<GameStats> build() async {
    return await ref.read(statisticsRepositoryProvider).loadStats();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(statisticsRepositoryProvider).loadStats();
    });
  }

  Future<void> recordGameCompleted({
    required Difficulty difficulty,
    required int timeSeconds,
    required int mistakes,
  }) async {
    await ref.read(statisticsRepositoryProvider).recordGameCompleted(
          difficulty: difficulty,
          timeSeconds: timeSeconds,
          mistakes: mistakes,
        );
    await refresh();
  }

  Future<void> resetStats() async {
    await ref.read(statisticsRepositoryProvider).resetStats();
    await refresh();
  }
}

final statisticsProvider = AsyncNotifierProvider<Statistics, GameStats>(() {
  return Statistics();
});
