import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sudoku_master/l10n/generated/app_localizations.dart';

import 'package:sudoku_master/features/game/domain/models/game_enums.dart';
import 'package:sudoku_master/features/game/presentation/providers/game_controller.dart';
import 'package:sudoku_master/features/game/presentation/providers/timer_controller.dart';
import 'package:sudoku_master/features/game/presentation/widgets/sudoku_cell_widget.dart';
import 'package:sudoku_master/features/game/presentation/widgets/numpad_widget.dart';
import 'package:sudoku_master/features/game/presentation/widgets/win_dialog.dart';
import 'package:sudoku_master/features/game/presentation/widgets/game_over_dialog.dart';
import 'package:sudoku_master/features/game/presentation/widgets/hint_dialog.dart';

import 'package:sudoku_master/features/game/data/repositories/game_repository.dart';
import 'package:sudoku_master/features/statistics/presentation/providers/statistics_provider.dart';
import 'package:sudoku_master/features/settings/presentation/providers/settings_controller.dart';
import '../../../../core/theme/themed_background.dart';

class GameScreen extends HookConsumerWidget {
  final Difficulty difficulty;
  final GameMode gameMode;
  final SavedGameData? savedGameData;
  
  const GameScreen({
    super.key, 
    this.difficulty = Difficulty.medium, 
    this.gameMode = GameMode.classic,
    this.savedGameData,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider((difficulty: difficulty, mode: gameMode)));
    final controller = ref.read(gameControllerProvider((difficulty: difficulty, mode: gameMode)).notifier);

    final timerController = ref.read(timerControllerProvider.notifier);
    final settingsState = ref.watch(settingsControllerProvider);
    final colorScheme = Theme.of(context).colorScheme;

    // Timer'ı otomatik başlat
    useEffect(() {
      if (savedGameData != null) {
        // Kaydedilmiş oyunu yükle
        Future.microtask(() async {
          await controller.loadGame(savedGameData!);
        });
      } else {
        // Yeni oyun için timer'ı başlat
        timerController.start();
      }
      return () {};
    }, []);

    // App Lifecycle Listener
    useOnAppLifecycleStateChange((previous, current) {
      if (gameState.board.status != GameStatus.playing) return;
      
      if (current == AppLifecycleState.paused || current == AppLifecycleState.inactive) {
        timerController.pause();
      } else if (current == AppLifecycleState.resumed) {
        timerController.resume();
      }
    });

    // Kalan sayıları hesapla
    final remainingNumbers = useMemoized(() {
      final counts = <int, int>{};
      for (var i = 1; i <= 9; i++) {
        counts[i] = 9;
      }
      
      for (var row in gameState.board.grid) {
        for (var cell in row) {
          if (cell.value != null) {
            counts[cell.value!] = (counts[cell.value!] ?? 9) - 1;
          }
        }
      }
      return counts;
    }, [gameState.board.grid]);

    // Oyun bittiğinde timer'ı durdur ve dialog göster
    useEffect(() {
      if (gameState.board.status == GameStatus.solved) {
        timerController.pause();
        
        // Dialog'ı bir frame sonra göster
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => WinDialog(
              time: timerController.getFormattedTime(),
              onNewGame: () async {
                // İstatistikleri kaydet
                await ref.read(statisticsProvider.notifier).recordGameCompleted(
                  difficulty: difficulty,
                  timeSeconds: ref.read(timerControllerProvider),
                  mistakes: gameState.mistakes,
                );
                
                if (context.mounted) {
                  Navigator.of(context).pop();
                  controller.newGame(difficulty);
                  timerController.reset();
                  timerController.start();
                }
              },
              onMenu: () async {
                // İstatistikleri kaydet
                await ref.read(statisticsProvider.notifier).recordGameCompleted(
                  difficulty: difficulty,
                  timeSeconds: ref.read(timerControllerProvider),
                  mistakes: gameState.mistakes,
                );
                
                if (context.mounted) {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                }
              },
            ),
          );
        });
      } else if (gameState.board.status == GameStatus.gameOver) {
        timerController.pause();
        
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => GameOverDialog(
              onNewGame: () {
                Navigator.of(context).pop();
                controller.newGame(difficulty);
                timerController.reset();
                timerController.start();
              },
              onMenu: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          );
        });
      }
      return () {};
    }, [gameState.board.status]);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        
        // Geri tuşuna basıldığında oyunu kaydet
        if (gameState.board.status == GameStatus.playing) {
          await controller.saveGame();
        }
        
        if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.appTitle),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(
                settingsState.isSoundEnabled ? Icons.volume_up : Icons.volume_off,
                color: settingsState.isSoundEnabled ? null : colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              onPressed: () => ref.read(settingsControllerProvider.notifier).toggleSound(),
            ),
            IconButton(
              icon: Icon(
                settingsState.isHapticsEnabled ? Icons.vibration : Icons.smartphone,
                color: settingsState.isHapticsEnabled ? null : colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              onPressed: () => ref.read(settingsControllerProvider.notifier).toggleHaptics(),
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                controller.newGame(difficulty);
                timerController.reset();
                timerController.start();
              },
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'checkpoint') {
                  controller.createCheckpoint();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.checkpointCreated)),
                  );
                } else if (value == 'restore') {
                  controller.restoreCheckpoint();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.checkpointRestored)),
                  );
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'checkpoint',
                  child: ListTile(
                    leading: const Icon(Icons.flag),
                    title: Text(AppLocalizations.of(context)!.createCheckpoint),
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'restore',
                  enabled: gameState.checkpointBoard != null,
                  child: ListTile(
                    leading: const Icon(Icons.restore),
                    title: Text(AppLocalizations.of(context)!.restoreCheckpoint),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: ThemedBackground(
          child: Column(
          children: [
            // Bilgi Çubuğu (Zamanlayıcı ve Hatalar)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Zorluk Seviyesi
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      _getDifficultyLabel(context, difficulty),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),

                  // Zamanlayıcı
                    const GameTimer(),
                  // Hata Sayacı
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: gameState.mistakes >= gameState.maxMistakes - 1 
                          ? colorScheme.errorContainer 
                          : colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: gameState.mistakes >= gameState.maxMistakes - 1 
                            ? colorScheme.error 
                            : colorScheme.outline.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.close_rounded, 
                          size: 16, 
                          color: (settingsState.enableMistakeLimit && gameState.mistakes >= gameState.maxMistakes - 1) 
                              ? colorScheme.error 
                              : colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          settingsState.enableMistakeLimit 
                              ? '${gameState.mistakes}/${gameState.maxMistakes}'
                              : '${gameState.mistakes}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: (settingsState.enableMistakeLimit && gameState.mistakes >= gameState.maxMistakes - 1) 
                                ? colorScheme.error 
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (settingsState.isOneHandedMode)
              const Spacer(flex: 1),
            Expanded(
              flex: settingsState.isOneHandedMode ? 3 : 1, // Give more space to grid area but push it down? No, expanded takes available space.
              // Actually, to push it down, we want space ABOVE the grid.
              // But the grid is in Expanded.
              // Let's add a Spacer ABOVE the grid if One-Handed Mode is on.
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(width: 2, color: colorScheme.outline),
                    ),
                    child: Stack(
                      children: [
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 9,
                          ),
                          itemCount: 81,
                          itemBuilder: (context, index) {
                            final row = index ~/ 9;
                            final col = index % 9;
                            final cell = gameState.board.grid[row][col];
                            
                            final isSelected = gameState.selectedRow == row && gameState.selectedCol == col;
                            final isRelated = (gameState.selectedRow == row || 
                                             gameState.selectedCol == col || 
                                             (gameState.selectedRow != null && 
                                              gameState.selectedCol != null &&
                                              (row ~/ 3 == gameState.selectedRow! ~/ 3 && 
                                               col ~/ 3 == gameState.selectedCol! ~/ 3)));
                            final isHighlighted = cell.value != null && cell.value == gameState.highlightedNumber;
                                               
                            return SudokuCellWidget(
                              cell: cell,
                              isSelected: isSelected,
                              isRelated: isRelated,
                              isHighlightedNumber: isHighlighted,
                              onTap: () => controller.selectCell(row, col),
                            );
                          },
                        ),
                          IgnorePointer(
                            child: CustomPaint(
                              size: Size.infinite,
                              painter: GridLinesPainter(
                                colorScheme.outline,
                                gameMode: gameState.board.gameMode,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () {
                          final hint = controller.showHint();
                          if (hint != null) {
                            showDialog(
                              context: context,
                              builder: (context) => HintDialog(
                                hint: hint,
                                onApply: () {
                                  Navigator.of(context).pop();
                                  controller.selectCell(hint.row, hint.col);
                                  controller.inputNumber(hint.value);
                                },
                                onCancel: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('İpucu bulunamadı'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.lightbulb),
                        style: IconButton.styleFrom(
                          backgroundColor: colorScheme.surface,
                          foregroundColor: colorScheme.primary,
                        ),
                      ),
                      Text(AppLocalizations.of(context)!.hint),
                    ],
                  ),
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: gameState.history.isNotEmpty ? controller.undo : null,
                        icon: const Icon(Icons.undo),
                        style: IconButton.styleFrom(
                          backgroundColor: colorScheme.surface,
                          foregroundColor: colorScheme.tertiary,
                        ),
                      ),
                      Text(AppLocalizations.of(context)!.undo),
                    ],
                  ),
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: controller.clearCell,
                        icon: const Icon(Icons.backspace_outlined),
                        style: IconButton.styleFrom(
                          backgroundColor: colorScheme.surface,
                          foregroundColor: colorScheme.error,
                        ),
                      ),
                      Text(AppLocalizations.of(context)!.clear),
                    ],
                  ),
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: controller.toggleNoteMode,
                        icon: Icon(
                          gameState.isNoteMode ? Icons.edit : Icons.edit_off_outlined,
                          color: gameState.isNoteMode ? colorScheme.primary : null,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: gameState.isNoteMode ? colorScheme.primaryContainer : colorScheme.surface,
                          foregroundColor: gameState.isNoteMode ? colorScheme.onPrimaryContainer : colorScheme.secondary,
                        ),
                      ),
                      Text(AppLocalizations.of(context)!.notes),
                    ],
                  ),
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: controller.autoFillNotes,
                        icon: const Icon(Icons.auto_fix_high),
                        style: IconButton.styleFrom(
                          backgroundColor: colorScheme.surface,
                          foregroundColor: colorScheme.secondary,
                        ),
                      ),
                      Text(AppLocalizations.of(context)!.autoNote),
                    ],
                  ),
                  Column(
                    children: [
                      IconButton.filledTonal(
                        onPressed: controller.toggleInputMode,
                        icon: Icon(
                          gameState.isDigitFirst ? Icons.touch_app : Icons.ads_click,
                          color: gameState.isDigitFirst ? colorScheme.primary : null,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: gameState.isDigitFirst ? colorScheme.primaryContainer : colorScheme.surface,
                          foregroundColor: gameState.isDigitFirst ? colorScheme.onPrimaryContainer : colorScheme.secondary,
                        ),
                      ),
                      Text(gameState.isDigitFirst 
                          ? AppLocalizations.of(context)!.digitFirst 
                          : AppLocalizations.of(context)!.cellFirst),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: NumpadWidget(
                onNumberPressed: controller.inputNumber,
                remainingNumbers: remainingNumbers,
              ),
            ),
            const SizedBox(height: 32),
          ],
        ).animate(
          key: ValueKey(gameState.mistakes), 
          autoPlay: !settingsState.isBatterySaverEnabled && gameState.mistakes > 0
        ).shake(duration: 400.ms, hz: 4, curve: Curves.easeInOutCubic),
      ),
    ),
    );
  }

  String _getDifficultyLabel(BuildContext context, Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return AppLocalizations.of(context)!.difficultyEasy.toUpperCase();
      case Difficulty.medium:
        return AppLocalizations.of(context)!.difficultyMedium.toUpperCase();
      case Difficulty.hard:
        return AppLocalizations.of(context)!.difficultyHard.toUpperCase();
      case Difficulty.expert:
        return AppLocalizations.of(context)!.difficultyExpert.toUpperCase();
    }
  }
}

class GridLinesPainter extends CustomPainter {
  final Color color;
  final GameMode gameMode;
  
  GridLinesPainter(this.color, {this.gameMode = GameMode.classic});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.square;

    final cellWidth = size.width / 9;
    final cellHeight = size.height / 9;

    // Draw vertical lines
    for (int i = 1; i < 3; i++) {
      final x = i * 3 * cellWidth;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw horizontal lines
    for (int i = 1; i < 3; i++) {
      final y = i * 3 * cellHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Draw Diagonals for X-Sudoku
    if (gameMode == GameMode.diagonal) {
      final diagonalPaint = Paint()
        ..color = color.withValues(alpha: 0.3) // More subtle for diagonals
        ..strokeWidth = 6.0 // Thicker but transparent
        ..strokeCap = StrokeCap.round;

      // Main Diagonal
      canvas.drawLine(Offset(0, 0), Offset(size.width, size.height), diagonalPaint);
      
      // Anti-Diagonal
      canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), diagonalPaint);
    }
  }

  @override
  bool shouldRepaint(covariant GridLinesPainter oldDelegate) => 
      oldDelegate.color != color || oldDelegate.gameMode != gameMode;
}

class GameTimer extends ConsumerWidget {
  const GameTimer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);
    final timerController = ref.watch(timerControllerProvider.notifier);
    // We need to watch the state to trigger rebuilds, even if we use the controller for formatting
    ref.watch(timerControllerProvider);
    final colorScheme = Theme.of(context).colorScheme;

    if (!settingsState.showTimer) return const SizedBox.shrink();

    return Row(
      children: [
        Icon(Icons.timer_outlined, size: 18, color: colorScheme.primary),
        const SizedBox(width: 4),
        Text(
          timerController.getFormattedTime(),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
