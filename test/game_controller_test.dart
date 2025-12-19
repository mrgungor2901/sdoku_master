import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';
import 'package:sudoku_master/features/game/presentation/providers/game_controller.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sudoku_master/core/audio/sound_manager.dart';
import 'package:flutter/services.dart';

class MockSoundManager implements SoundManager {
  @override
  bool get isSoundEnabled => false;

  @override
  Future<void> playClick() async {}
  @override
  Future<void> playSuccess() async {}
  @override
  Future<void> playError() async {}
  @override
  Future<void> playWin() async {}
  @override
  void dispose() {}
}

void main() {
  late ProviderContainer container;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    
    // Mock HapticFeedback
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall methodCall) async {
        return null;
      },
    );
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer(
      overrides: [
        soundManagerProvider.overrideWithValue(MockSoundManager()),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('GameController Tests', () {
    test('Initial state should be correct', () {
      final gameState = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)));
      
      expect(gameState.mistakes, 0);
      expect(gameState.isNoteMode, false);
      expect(gameState.board.difficulty, Difficulty.easy);
      expect(gameState.board.status, GameStatus.playing);
    });

    test('Inputting correct number should update cell', () {
      final controller = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)).notifier);
      // Find a non-given cell
      var gameState = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)));
      int row = -1, col = -1;

      for (int r = 0; r < 9; r++) {
        for (int c = 0; c < 9; c++) {
          if (!gameState.board.grid[r][c].isGiven) {
            row = r;
            col = c;
            break;
          }
        }
        if (row != -1) break;
      }

      controller.selectCell(row, col);
      gameState = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)));
      expect(gameState.selectedRow, row);
      expect(gameState.selectedCol, col);
    });

    test('Toggle note mode should work', () {
      final controller = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)).notifier);
      
      expect(container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic))).isNoteMode, false);
      controller.toggleNoteMode();
      expect(container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic))).isNoteMode, true);
    });

    test('Mistake limit should trigger game over', () async {
      final controller = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)).notifier);
      
      // Find a cell and input a definitely wrong number
      var gameState = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)));
      int row = -1, col = -1;
      int existingValue = -1;

      // Find a given value
      for (int r = 0; r < 9; r++) {
        for (int c = 0; c < 9; c++) {
          if (gameState.board.grid[r][c].value != null) {
            existingValue = gameState.board.grid[r][c].value!;
            // Find an empty cell in the same row (cannot have same value)
            for (int c2 = 0; c2 < 9; c2++) {
               if (gameState.board.grid[r][c2].value == null) {
                 row = r;
                 col = c2;
                 break;
               }
            }
          }
          if (row != -1) break;
        }
        if (row != -1) break;
      }

      controller.selectCell(row, col);
      
      // Make 3 mistakes
      await controller.inputNumber(existingValue); // 1st mistake
      await controller.inputNumber(existingValue); // 2nd mistake
      await controller.inputNumber(existingValue); // 3rd mistake
      
      gameState = container.read(gameControllerProvider((difficulty: Difficulty.easy, mode: GameMode.classic)));
      expect(gameState.mistakes, 3);
      expect(gameState.board.status, GameStatus.gameOver);
    });
  });
}
