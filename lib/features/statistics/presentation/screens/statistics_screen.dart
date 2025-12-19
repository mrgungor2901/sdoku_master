import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/statistics_provider.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../domain/models/achievement.dart';
import 'package:sudoku_master/l10n/generated/app_localizations.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(statisticsProvider);



    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.statistics),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(statisticsProvider.notifier).refresh(),
          ),
        ],
      ),
      body: statsAsync.when(
        data: (stats) => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(context, AppLocalizations.of(context)!.general),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.check_circle_outline_rounded,
                      color: Colors.green,
                      value: stats.totalGamesCompleted.toString(),
                      label: AppLocalizations.of(context)!.completed,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.games_outlined,
                      color: Colors.blue,
                      value: stats.totalGamesPlayed.toString(),
                      label: AppLocalizations.of(context)!.totalGames,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, AppLocalizations.of(context)!.streak),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.local_fire_department_outlined,
                      color: Colors.orange,
                      value: stats.currentStreak.toString(),
                      label: AppLocalizations.of(context)!.current,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.emoji_events_outlined,
                      color: Colors.amber,
                      value: stats.longestStreak.toString(),
                      label: AppLocalizations.of(context)!.best,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, AppLocalizations.of(context)!.difficultyBased),
              const SizedBox(height: 12),
              _DifficultyStatCard(
                difficultyName: AppLocalizations.of(context)!.difficultyEasy,
                completedCount: stats.easyCompleted,
                bestTimeSeconds: stats.bestTimeEasy,
                color: Colors.green,
              ),
              const SizedBox(height: 12),
              _DifficultyStatCard(
                difficultyName: AppLocalizations.of(context)!.difficultyMedium,
                completedCount: stats.mediumCompleted,
                bestTimeSeconds: stats.bestTimeMedium,
                color: Colors.orange,
              ),
              const SizedBox(height: 12),
              _DifficultyStatCard(
                difficultyName: AppLocalizations.of(context)!.difficultyHard,
                completedCount: stats.hardCompleted,
                bestTimeSeconds: stats.bestTimeHard,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              _DifficultyStatCard(
                difficultyName: AppLocalizations.of(context)!.difficultyExpert,
                completedCount: stats.expertCompleted,
                bestTimeSeconds: stats.bestTimeExpert,
                color: Colors.purple,
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, AppLocalizations.of(context)!.achievements),
              const SizedBox(height: 12),
              _AchievementsSection(achievements: stats.achievements),
              const SizedBox(height: 24),
              _buildSectionTitle(context, AppLocalizations.of(context)!.progression),
              const SizedBox(height: 12),
              _PerformanceChart(scores: stats.recentGameScores),
              const SizedBox(height: 24),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Hata: $error')),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DifficultyStatCard extends StatelessWidget {
  final String difficultyName;
  final int completedCount;
  final int? bestTimeSeconds;
  final Color color;

  const _DifficultyStatCard({
    required this.difficultyName,
    required this.completedCount,
    required this.bestTimeSeconds,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  difficultyName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  '$completedCount ${AppLocalizations.of(context)!.completed}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.timer_outlined, size: 16, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 4),
              Text(
                bestTimeSeconds != null ? _formatTime(bestTimeSeconds!) : '-',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: bestTimeSeconds != null ? color : theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

class _AchievementsSection extends StatelessWidget {
  final List<Achievement> achievements;

  const _AchievementsSection({required this.achievements});

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) {
      return Center(child: Text(AppLocalizations.of(context)!.noAchievements));
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        final achievement = achievements[index];
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final isUnlocked = achievement.isUnlocked;

        return Container(
          decoration: BoxDecoration(
            color: isUnlocked ? colorScheme.primaryContainer : theme.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isUnlocked ? colorScheme.primary : theme.dividerColor,
              width: isUnlocked ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                achievement.icon,
                size: 32,
                color: isUnlocked ? colorScheme.primary : theme.disabledColor,
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  achievement.title,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? colorScheme.onPrimaryContainer : theme.disabledColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PerformanceChart extends StatelessWidget {
  final List<int> scores;

  const _PerformanceChart({required this.scores});

  @override
  Widget build(BuildContext context) {
    if (scores.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(child: Text(AppLocalizations.of(context)!.noGameData)),
      );
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Son 10 oyun
    final recentScores = scores.length > 10 ? scores.sublist(scores.length - 10) : scores;

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: recentScores.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value.toDouble());
              }).toList(),
              isCurved: true,
              color: colorScheme.primary,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
