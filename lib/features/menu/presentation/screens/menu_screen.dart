import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sudoku_master/l10n/generated/app_localizations.dart';

import 'package:sudoku_master/features/game/domain/models/game_enums.dart';
import '../../../../core/theme/themed_background.dart';

import '../../../game/presentation/screens/game_screen.dart';
import '../../../game/presentation/providers/game_controller.dart';
import '../../../game/presentation/providers/game_repository_provider.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../game/data/repositories/game_repository.dart';
import '../../../statistics/presentation/screens/statistics_screen.dart';
import '../../../tutorial/presentation/screens/tutorial_screen.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  GameMode _selectedGameMode = GameMode.classic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final gameRepository = ref.watch(gameRepositoryProvider);

    return Scaffold(
      body: ThemedBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Ekran yüksekliği kontrolü (küçük ekranlar için scroll gerekebilir)
              final isSmallScreen = constraints.maxHeight < 700;

              return SingleChildScrollView(
                physics: isSmallScreen ? const BouncingScrollPhysics() : const NeverScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    maxHeight: isSmallScreen ? double.infinity : constraints.maxHeight,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo ve Başlık
                            if (!isSmallScreen) const Spacer(flex: 2),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                Icons.grid_on_rounded,
                                size: 48,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              AppLocalizations.of(context)!.appTitle,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                                letterSpacing: 1.1,
                              ),
                            ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOutBack),
                            
                            const SizedBox(height: 8),
                            Text(
                              AppLocalizations.of(context)!.selectDifficulty,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOutBack),
                            
                            if (!isSmallScreen) const Spacer(flex: 1),
                            const SizedBox(height: 24),

                            // Game Mode Selector
                            SegmentedButton<GameMode>(
                              segments: [
                                ButtonSegment<GameMode>(
                                  value: GameMode.classic,
                                  label: Text(AppLocalizations.of(context)!.gameModeClassic),
                                  icon: const Icon(Icons.grid_3x3),
                                ),
                                ButtonSegment<GameMode>(
                                  value: GameMode.diagonal,
                                  label: Text(AppLocalizations.of(context)!.gameModeXSudoku),
                                  icon: const Icon(Icons.close),
                                ),
                              ],
                              selected: {_selectedGameMode},
                              onSelectionChanged: (Set<GameMode> newSelection) {
                                setState(() {
                                  _selectedGameMode = newSelection.first;
                                });
                              },
                              style: ButtonStyle(
                                visualDensity: VisualDensity.compact,
                                side: WidgetStateProperty.all(
                                  BorderSide(color: colorScheme.outline.withValues(alpha: 0.5)),
                                ),
                                backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
                                  if (states.contains(WidgetState.selected)) {
                                    return colorScheme.secondaryContainer;
                                  }
                                  return Colors.transparent;
                                }),
                                foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
                                  if (states.contains(WidgetState.selected)) {
                                    return colorScheme.onSecondaryContainer;
                                  }
                                  return colorScheme.onSurface;
                                }),
                              ),
                            ).animate().fadeIn(delay: 300.ms),
                            const SizedBox(height: 16),

                            // Devam Et / Bitir Butonları
                            FutureBuilder<SavedGameData?>(
                              future: gameRepository.loadGame(),
                              builder: (context, snapshot) {
                                if (snapshot.hasData && snapshot.data != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 16.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: FilledButton.icon(
                                            onPressed: () => _continueGame(context, snapshot.data!),
                                            icon: const Icon(Icons.play_arrow_rounded),
                                            label: Text(AppLocalizations.of(context)!.continueGame),
                                            style: FilledButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(vertical: 12),
                                              minimumSize: const Size(double.infinity, 48),
                                              shape: const RoundedRectangleBorder(
                                                borderRadius: BorderRadius.horizontal(left: Radius.circular(24), right: Radius.circular(4)),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          flex: 1,
                                          child: FilledButton(
                                            onPressed: () async {
                                              await gameRepository.clearSavedGame();
                                              setState(() {});
                                            },
                                            style: FilledButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(vertical: 12),
                                              minimumSize: const Size(double.infinity, 48),
                                              backgroundColor: colorScheme.errorContainer,
                                              foregroundColor: colorScheme.onErrorContainer,
                                              shape: const RoundedRectangleBorder(
                                                borderRadius: BorderRadius.horizontal(left: Radius.circular(4), right: Radius.circular(24)),
                                              ),
                                            ),
                                            child: const Icon(Icons.close_rounded),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),

                            // Zorluk Seviyeleri Listesi
                            _DifficultyCard(
                              difficulty: Difficulty.easy,
                              color: const Color(0xFF66BB6A), // Soft Yeşil
                              emptyCells: 30,
                              onTap: () => _startGame(context, Difficulty.easy),
                            ),
                            const SizedBox(height: 12),
                            _DifficultyCard(
                              difficulty: Difficulty.medium,
                              color: const Color(0xFFFFA726), // Soft Turuncu
                              emptyCells: 45,
                              onTap: () => _startGame(context, Difficulty.medium),
                            ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
                            const SizedBox(height: 12),
                            _DifficultyCard(
                              difficulty: Difficulty.hard,
                              color: const Color(0xFFEF5350), // Soft Kırmızı
                              emptyCells: 55,
                              onTap: () => _startGame(context, Difficulty.hard),
                            ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
                            const SizedBox(height: 12),
                            _DifficultyCard(
                              difficulty: Difficulty.expert,
                              color: const Color(0xFFAB47BC), // Soft Mor
                              emptyCells: 65,
                              onTap: () => _startGame(context, Difficulty.expert),
                            ).animate().fadeIn(delay: 600.ms).slideX(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
                            
                            if (!isSmallScreen) const Spacer(flex: 3),
                            const SizedBox(height: 24),

                            // Alt Menü
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton.filled(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => const StatisticsScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.bar_chart_rounded),
                                  tooltip: AppLocalizations.of(context)!.statistics,
                                ),
                                const SizedBox(width: 16),
                                IconButton.filled(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => const SettingsScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.settings_rounded),
                                  tooltip: AppLocalizations.of(context)!.settings,
                                ),
                                const SizedBox(width: 16),
                                IconButton.filled(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => const TutorialScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.question_mark_rounded),
                                  tooltip: AppLocalizations.of(context)!.howToPlay,
                                ),
                              ],
                            ).animate().fadeIn(delay: 800.ms).scale(duration: 400.ms, curve: Curves.easeOutBack),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _startGame(BuildContext context, Difficulty difficulty) async {
    // Yeni oyun başlatmadan önce eski oyunu temizle
    await ref.read(gameRepositoryProvider).clearSavedGame();
    
    // Controller'ı sıfırla ve yeni oyun başlat
    final controller = ref.read(gameControllerProvider((difficulty: difficulty, mode: _selectedGameMode)).notifier);
    controller.newGame(difficulty, mode: _selectedGameMode);

    if (context.mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => GameScreen(
            difficulty: difficulty,
            gameMode: _selectedGameMode,
          ),
        ),
      );
      setState(() {});
    }
  }

  Future<void> _continueGame(BuildContext context, SavedGameData savedGameData) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GameScreen(
          difficulty: savedGameData.board.difficulty,
          gameMode: savedGameData.board.gameMode,
          savedGameData: savedGameData,
        ),
      ),
    );
    setState(() {});
  }
}

class _DifficultyCard extends StatelessWidget {
  final Difficulty difficulty;
  final Color color;
  final int emptyCells;
  final VoidCallback onTap;

  const _DifficultyCard({
    required this.difficulty,
    required this.color,
    required this.emptyCells,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // İkon Kutusu
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _getIconForDifficulty(difficulty),
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              
              // Metinler
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getDifficultyName(context, difficulty),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Ok İkonu
              Icon(
                Icons.chevron_right_rounded,
                color: color.withValues(alpha: 0.5),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDifficultyName(BuildContext context, Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return AppLocalizations.of(context)!.difficultyEasy;
      case Difficulty.medium:
        return AppLocalizations.of(context)!.difficultyMedium;
      case Difficulty.hard:
        return AppLocalizations.of(context)!.difficultyHard;
      case Difficulty.expert:
        return AppLocalizations.of(context)!.difficultyExpert;
    }
  }

  IconData _getIconForDifficulty(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return Icons.sentiment_satisfied_rounded;
      case Difficulty.medium:
        return Icons.sentiment_neutral_rounded;
      case Difficulty.hard:
        return Icons.sentiment_dissatisfied_rounded;
      case Difficulty.expert:
        return Icons.whatshot_rounded;
    }
  }
}
