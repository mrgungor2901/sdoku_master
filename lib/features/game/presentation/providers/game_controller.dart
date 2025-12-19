import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';
import 'package:sudoku_master/features/game/domain/models/sudoku_board.dart';
import '../../domain/models/sudoku_cell.dart';
import '../../data/datasources/sudoku_generator.dart';
import '../../data/repositories/game_repository.dart';
import '../../domain/services/hint_service.dart';
import '../../domain/models/hint.dart';
import 'game_repository_provider.dart';
import 'timer_controller.dart';
import '../../../../core/audio/sound_manager.dart';
import '../../../settings/presentation/providers/settings_controller.dart';
import 'package:vibration/vibration.dart';
import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  final SudokuBoard board;
  final int? selectedRow;
  final int? selectedCol;
  final int? highlightedNumber;
  final int mistakes;
  final int maxMistakes;
  final bool isNoteMode;
  final NoteType noteType;
  final bool isDigitFirst;
  final List<SudokuBoard> history;
  final SudokuBoard? checkpointBoard;

  const GameState({
    required this.board,
    this.selectedRow,
    this.selectedCol,
    this.highlightedNumber,
    this.mistakes = 0,
    this.maxMistakes = 3,
    this.isNoteMode = false,
    this.noteType = NoteType.center,
    this.isDigitFirst = false,
    this.history = const [],
    this.checkpointBoard,
  });

  GameState copyWith({
    SudokuBoard? board,
    int? selectedRow,
    int? selectedCol,
    int? highlightedNumber,
    int? mistakes,
    int? maxMistakes,
    bool? isNoteMode,
    NoteType? noteType,
    bool? isDigitFirst,
    List<SudokuBoard>? history,
    SudokuBoard? checkpointBoard,
  }) {
    return GameState(
      board: board ?? this.board,
      selectedRow: selectedRow ?? this.selectedRow,
      selectedCol: selectedCol ?? this.selectedCol,
      highlightedNumber: highlightedNumber ?? this.highlightedNumber,
      mistakes: mistakes ?? this.mistakes,
      maxMistakes: maxMistakes ?? this.maxMistakes,
      isNoteMode: isNoteMode ?? this.isNoteMode,
      noteType: noteType ?? this.noteType,
      isDigitFirst: isDigitFirst ?? this.isDigitFirst,
      history: history ?? this.history,
      checkpointBoard: checkpointBoard ?? this.checkpointBoard,
    );
  }

  @override
  List<Object?> get props => [
        board,
        selectedRow,
        selectedCol,
        highlightedNumber,
        mistakes,
        maxMistakes,
        isNoteMode,
        noteType,
        isDigitFirst,
        history,
        checkpointBoard,
      ];
}

class GameController extends StateNotifier<GameState> {
  final Ref ref;
  final Difficulty difficulty;
  final GameMode gameMode;

  GameController(this.ref, this.difficulty, this.gameMode) : super(GameState(
    board: SudokuGenerator.generate(difficulty, mode: gameMode),
    isDigitFirst: ref.read(settingsControllerProvider).defaultDigitFirst,
  )) {
    // Yeni oyun başladığında kaydedilmiş oyunu temizle
    ref.read(gameRepositoryProvider).clearSavedGame();
  }

  void newGame(Difficulty difficulty, {GameMode? mode}) {
    final targetMode = mode ?? state.board.gameMode;
    state = GameState(
      board: SudokuGenerator.generate(difficulty, mode: targetMode),
      history: [],
    );
    
    // Yeni oyun başladığında kaydedilmiş oyunu temizle
    ref.read(gameRepositoryProvider).clearSavedGame();
  }

  /// Oyun durumunu kaydet
  Future<void> saveGame() async {
    final timerSeconds = ref.read(timerControllerProvider);
    await ref.read(gameRepositoryProvider).saveGame(
      board: state.board,
      elapsedSeconds: timerSeconds,
      mistakes: state.mistakes,
    );
  }

  /// Kaydedilmiş oyunu yükle
  Future<void> loadGame(SavedGameData savedData) async {
    state = GameState(
      board: savedData.board,
      mistakes: savedData.mistakes,
      history: [],
    );
    
    // Timer'ı yükle
    final timerController = ref.read(timerControllerProvider.notifier);
    timerController.reset();
    timerController.state = savedData.elapsedSeconds;
    timerController.start();
  }

  /// İpucu göster
  Hint? showHint() {
    return HintService.findHint(state.board);
  }

  void undo() {
    if (state.history.isEmpty) return;

    final previousBoard = state.history.last;
    final newHistory = List<SudokuBoard>.from(state.history)..removeLast();

    state = state.copyWith(
      board: previousBoard,
      history: newHistory,
    );
  }

  void createCheckpoint() {
    state = state.copyWith(checkpointBoard: state.board);
  }

  void restoreCheckpoint() {
    if (state.checkpointBoard != null) {
      _saveToHistory(); // Save current state to history before restoring, just in case
      state = state.copyWith(board: state.checkpointBoard);
    }
  }

  void _saveToHistory() {
    final newHistory = List<SudokuBoard>.from(state.history)..add(state.board);
    // Limit history size if needed, e.g., 20 moves
    if (newHistory.length > 20) {
      newHistory.removeAt(0);
    }
    state = state.copyWith(history: newHistory);
  }

  void selectCell(int row, int col) {
    final cell = state.board.grid[row][col];
    
    // Digit-First Mode Logic
    if (state.isDigitFirst && state.highlightedNumber != null) {
      // If a number is selected (highlighted), try to input it into the tapped cell
      // But first, update selection to the tapped cell so inputNumber knows where to put it
      state = state.copyWith(selectedRow: row, selectedCol: col);
      inputNumber(state.highlightedNumber!);
      return;
    }

    state = state.copyWith(
      selectedRow: row, 
      selectedCol: col,
      highlightedNumber: cell.value, // In Cell-First, tapping a cell highlights its number
    );
  }

  void toggleInputMode() {
    state = state.copyWith(isDigitFirst: !state.isDigitFirst);
    // Reset selection/highlight when switching modes to avoid confusion
    state = state.copyWith(selectedRow: null, selectedCol: null, highlightedNumber: null);
  }

  void toggleNoteMode() {
    state = state.copyWith(isNoteMode: !state.isNoteMode);
  }

  void toggleNoteType() {
    state = state.copyWith(
      noteType: state.noteType == NoteType.center ? NoteType.corner : NoteType.center,
    );
  }

  Future<void> inputNumber(int number) async {
    // In Digit-First mode, tapping a number on the numpad just selects it as the active brush
    if (state.isDigitFirst && state.selectedRow == null && state.selectedCol == null) {
      state = state.copyWith(highlightedNumber: number);
      return;
    }
    
    // If we are in Digit-First mode, and we have a selection (from selectCell), proceed.
    // If we are in Cell-First mode, we need a selection.
    final row = state.selectedRow;
    final col = state.selectedCol;
    
    // If no cell is selected, and we are NOT in Digit-First mode (or just switched), 
    // tapping a number might just highlight it? 
    // For now, let's keep it simple: if no cell selected, just highlight the number.
    if (row == null || col == null) {
       state = state.copyWith(highlightedNumber: number);
       return;
    }
    
    final currentBoard = state.board;
    final cell = currentBoard.grid[row][col];
    
    if (cell.isGiven) return;
    // Eğer hücre doğru doldurulmuşsa (hata değilse ve boş değilse) değiştirilemez
    if (cell.value != null && !cell.isError) return;

    final settings = ref.read(settingsControllerProvider);

    if (state.isNoteMode) {
      // Not eklemeden önce geçerlilik kontrolü
      if (!_isValidMove(state.board, row, col, number)) {
        if (settings.isSoundEnabled) ref.read(soundManagerProvider).playError();
        if (settings.isHapticsEnabled) {
          if (await Vibration.hasVibrator()) {
             Vibration.vibrate(duration: 500); // Hata için uzun titreşim
          } else {
             HapticFeedback.heavyImpact();
          }
        }
        return;
      }

      _saveToHistory();
      _toggleNote(row, col, number);
    } else {
      _saveToHistory();
      await _setCellValue(row, col, number);
      // In Digit-First mode, we want to keep the number highlighted/active
      // In Cell-First mode, we also usually keep it highlighted
      state = state.copyWith(highlightedNumber: number);
    }
  }

  void clearCell() {
    final row = state.selectedRow;
    final col = state.selectedCol;
    if (row == null || col == null) return;

    final cell = state.board.grid[row][col];
    if (cell.isGiven) return;
    
    // Eğer hem değer yok hem de not yoksa işlem yapma
    if (cell.value == null && cell.candidates.isEmpty) return;

    _saveToHistory();

    final newGrid = [
      for (int r = 0; r < 9; r++)
        [
          for (int c = 0; c < 9; c++)
            if (r == row && c == col)
              // Eğer değer varsa değeri sil (notlar kalabilir veya silinebilir, şimdilik notları tutuyoruz)
              // copyWith(value: null) çalışmadığı için (null check yüzünden) constructor kullanıyoruz
              cell.value != null
                  ? SudokuCell(
                      row: r,
                      col: c,
                      value: null,
                      isGiven: cell.isGiven,
                      isError: false,
                      candidates: cell.candidates,
                    )
                  : cell.copyWith(candidates: {}) // Değer yoksa notları sil
            else
              state.board.grid[r][c]
        ]
    ];

    state = state.copyWith(
      board: state.board.copyWith(grid: newGrid),
    );
  }

  void autoFillNotes() {
    _saveToHistory();
    
    // Önce tahtada hiç not var mı kontrol et
    bool hasAnyNotes = false;
    for (var row in state.board.grid) {
      for (var cell in row) {
        if (cell.candidates.isNotEmpty) {
          hasAnyNotes = true;
          break;
        }
      }
      if (hasAnyNotes) break;
    }

    final newGrid = [
      for (int r = 0; r < 9; r++)
        [
          for (int c = 0; c < 9; c++)
            if (state.board.grid[r][c].value == null)
              state.board.grid[r][c].copyWith(
                candidates: hasAnyNotes 
                    ? {} // Eğer not varsa temizle
                    : {  // Yoksa doldur
                        for (int n = 1; n <= 9; n++)
                          if (_isValidMove(state.board, r, c, n)) n
                      },
              )
            else
              state.board.grid[r][c]
        ]
    ];

    state = state.copyWith(
      board: state.board.copyWith(grid: newGrid),
    );
  }

  Future<void> _setCellValue(int row, int col, int number) async {
    // Check if valid move (simple check)
    bool isError = !_isValidMove(state.board, row, col, number);
    
    int newMistakes = state.mistakes;
    GameStatus newStatus = state.board.status;
    final settings = ref.read(settingsControllerProvider);

    if (isError) {
      newMistakes++;
      if (settings.enableMistakeLimit && newMistakes >= state.maxMistakes) {
        newStatus = GameStatus.gameOver;
      }
    }

    // Akıllı Not Temizleme: Eğer hamle doğruysa, ilgili hücrelerden notu sil
    List<List<SudokuCell>> newGrid = [
      for (int r = 0; r < 9; r++)
        [
          for (int c = 0; c < 9; c++)
            state.board.grid[r][c]
        ]
    ];

    // Hücreyi güncelle
    newGrid[row][col] = newGrid[row][col].copyWith(value: number, isError: isError);

    if (!isError) {
      // Satır, Sütun ve Kutudan notu sil
      for (int i = 0; i < 9; i++) {
        // Satır
        if (newGrid[row][i].value == null) {
          final newCandidates = Set<int>.from(newGrid[row][i].candidates)..remove(number);
          newGrid[row][i] = newGrid[row][i].copyWith(candidates: newCandidates);
        }
        // Sütun
        if (newGrid[i][col].value == null) {
          final newCandidates = Set<int>.from(newGrid[i][col].candidates)..remove(number);
          newGrid[i][col] = newGrid[i][col].copyWith(candidates: newCandidates);
        }
      }
      
      // Kutu
      final boxRow = row - row % 3;
      final boxCol = col - col % 3;
      for (int r = 0; r < 3; r++) {
        for (int c = 0; c < 3; c++) {
          final targetRow = boxRow + r;
          final targetCol = boxCol + c;
          if (newGrid[targetRow][targetCol].value == null) {
            final newCandidates = Set<int>.from(newGrid[targetRow][targetCol].candidates)..remove(number);
            newGrid[targetRow][targetCol] = newGrid[targetRow][targetCol].copyWith(candidates: newCandidates);
          }
        }
      }

      // Diagonals (X-Sudoku)
      if (state.board.gameMode == GameMode.diagonal) {
        // Main Diagonal
        if (row == col) {
          for (int i = 0; i < 9; i++) {
            if (newGrid[i][i].value == null) {
              final newCandidates = Set<int>.from(newGrid[i][i].candidates)..remove(number);
              newGrid[i][i] = newGrid[i][i].copyWith(candidates: newCandidates);
            }
          }
        }
        // Anti-Diagonal
        if (row + col == 8) {
          for (int i = 0; i < 9; i++) {
            if (newGrid[i][8 - i].value == null) {
              final newCandidates = Set<int>.from(newGrid[i][8 - i].candidates)..remove(number);
              newGrid[i][8 - i] = newGrid[i][8 - i].copyWith(candidates: newCandidates);
            }
          }
        }
      }
    }

    // Check if game is solved
    if (!isError && newStatus != GameStatus.gameOver && _isBoardComplete(newGrid)) {
      newStatus = GameStatus.solved;
      if (settings.isSoundEnabled) ref.read(soundManagerProvider).playWin();
    } else if (newStatus == GameStatus.gameOver) {
      if (settings.isSoundEnabled) ref.read(soundManagerProvider).playError();
      if (settings.isHapticsEnabled) {
        if (await Vibration.hasVibrator()) {
           Vibration.vibrate(duration: 1000); // Game Over için çok uzun titreşim
        } else {
           HapticFeedback.heavyImpact();
        }
      }
    } else if (isError) {
      if (settings.isSoundEnabled) ref.read(soundManagerProvider).playError();
      if (settings.isHapticsEnabled) {
        if (await Vibration.hasVibrator()) {
           Vibration.vibrate(duration: 500); // Hata için uzun titreşim
        } else {
           HapticFeedback.heavyImpact();
        }
      }
    } else {
      if (settings.isSoundEnabled) ref.read(soundManagerProvider).playSuccess();
    }

    state = state.copyWith(
      board: state.board.copyWith(grid: newGrid, status: newStatus),
      mistakes: newMistakes,
    );
  }

  void _toggleNote(int row, int col, int number) {
    final cell = state.board.grid[row][col];
    
    // Determine which set of candidates to modify based on current noteType
    final isCorner = state.noteType == NoteType.corner;
    final currentCandidates = isCorner ? cell.cornerCandidates : cell.candidates;
    final newCandidates = Set<int>.from(currentCandidates);
    
    if (newCandidates.contains(number)) {
      newCandidates.remove(number);
    } else {
      newCandidates.add(number);
    }

    final newGrid = [
      for (int r = 0; r < 9; r++)
        [
          for (int c = 0; c < 9; c++)
            if (r == row && c == col)
              state.board.grid[r][c].copyWith(
                candidates: isCorner ? cell.candidates : newCandidates,
                cornerCandidates: isCorner ? newCandidates : cell.cornerCandidates,
              )
            else
              state.board.grid[r][c]
        ]
    ];

    state = state.copyWith(
      board: state.board.copyWith(grid: newGrid),
    );
  }

  bool _isValidMove(SudokuBoard board, int row, int col, int number) {
    // Check row
    for (int i = 0; i < 9; i++) {
      if (i != col && board.grid[row][i].value == number) return false;
    }
    // Check col
    for (int i = 0; i < 9; i++) {
      if (i != row && board.grid[i][col].value == number) return false;
    }
    // Check box
    final boxRow = row - row % 3;
    final boxCol = col - col % 3;
    for (int r = 0; r < 3; r++) {
      for (int c = 0; c < 3; c++) {
        if ((boxRow + r != row || boxCol + c != col) && 
            board.grid[boxRow + r][boxCol + c].value == number) {
          return false;
        }
      }
    }

    // Check Diagonals (X-Sudoku)
    if (board.gameMode == GameMode.diagonal) {
      // Main Diagonal
      if (row == col) {
        for (int i = 0; i < 9; i++) {
          if (i != row && board.grid[i][i].value == number) return false;
        }
      }
      // Anti-Diagonal
      if (row + col == 8) {
        for (int i = 0; i < 9; i++) {
          if (i != row && board.grid[i][8 - i].value == number) return false;
        }
      }
    }

    return true;
  }

  bool _isBoardComplete(List<List<SudokuCell>> grid) {
    for (var row in grid) {
      for (var cell in row) {
        if (cell.value == null || cell.isError) return false;
      }
    }
    return true;
  }
}

typedef GameControllerFamily = ({Difficulty difficulty, GameMode mode});

final gameControllerProvider = StateNotifierProvider.autoDispose.family<GameController, GameState, GameControllerFamily>((ref, params) {
  return GameController(ref, params.difficulty, params.mode);
});
