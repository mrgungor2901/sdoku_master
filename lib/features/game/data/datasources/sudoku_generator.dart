import 'dart:math';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';
import 'package:sudoku_master/features/game/domain/models/sudoku_board.dart';
import '../../domain/models/sudoku_cell.dart';

class SudokuGenerator {
  static const int _size = 9;
  static const int _boxSize = 3;

  /// Generates a new Sudoku board with the given difficulty and mode.
  static SudokuBoard generate(Difficulty difficulty, {GameMode mode = GameMode.classic}) {
    // 1. Generate a full valid board
    final fullGrid = _generateFullGrid(mode);

    // 2. Remove numbers to create the puzzle
    final puzzleGrid = _removeNumbers(fullGrid, difficulty, mode);

    // 3. Convert to SudokuBoard
    return _createBoardFromGrid(puzzleGrid, difficulty, mode);
  }

  static List<List<int>> _generateFullGrid(GameMode mode) {
    final grid = List.generate(_size, (_) => List.filled(_size, 0));
    _fillGrid(grid, mode);
    return grid;
  }

  static bool _fillGrid(List<List<int>> grid, GameMode mode) {
    for (int row = 0; row < _size; row++) {
      for (int col = 0; col < _size; col++) {
        if (grid[row][col] == 0) {
          final numbers = List.generate(_size, (i) => i + 1)..shuffle();
          for (final number in numbers) {
            if (_isValid(grid, row, col, number, mode)) {
              grid[row][col] = number;
              if (_fillGrid(grid, mode)) {
                return true;
              }
              grid[row][col] = 0;
            }
          }
          return false;
        }
      }
    }
    return true;
  }

  static bool _isValid(List<List<int>> grid, int row, int col, int number, GameMode mode) {
    // Check row
    for (int i = 0; i < _size; i++) {
      if (grid[row][i] == number) return false;
    }

    // Check column
    for (int i = 0; i < _size; i++) {
      if (grid[i][col] == number) return false;
    }

    // Check 3x3 box
    final boxRow = row - row % _boxSize;
    final boxCol = col - col % _boxSize;
    for (int i = 0; i < _boxSize; i++) {
      for (int j = 0; j < _boxSize; j++) {
        if (grid[boxRow + i][boxCol + j] == number) return false;
      }
    }

    // Check Diagonals (X-Sudoku)
    if (mode == GameMode.diagonal) {
      // Main Diagonal (Top-Left to Bottom-Right)
      if (row == col) {
        for (int i = 0; i < _size; i++) {
          if (grid[i][i] == number) return false;
        }
      }
      
      // Anti-Diagonal (Top-Right to Bottom-Left)
      if (row + col == _size - 1) {
        for (int i = 0; i < _size; i++) {
          if (grid[i][_size - 1 - i] == number) return false;
        }
      }
    }

    return true;
  }

  static List<List<int?>> _removeNumbers(List<List<int>> fullGrid, Difficulty difficulty, GameMode mode) {
    final grid = fullGrid.map((row) => row.map((e) => e as int?).toList()).toList();
    final random = Random();
    
    int attempts = _getAttemptsForDifficulty(difficulty);
    
    while (attempts > 0) {
      int row = random.nextInt(_size);
      int col = random.nextInt(_size);
      
      while (grid[row][col] == null) {
        row = random.nextInt(_size);
        col = random.nextInt(_size);
      }
      
      final backup = grid[row][col];
      grid[row][col] = null;
      
      // Copy grid for solver
      final copyGrid = grid.map((r) => r.map((e) => e ?? 0).toList()).toList();
      
      // Check if unique solution exists (simplified: just check if it's still solvable, 
      // for true uniqueness we need to count solutions. 
      // For this demo, we'll assume removing 'attempts' number of cells is okay 
      // or implement a proper unique solver check if strictness is required.
      // Given the prompt asks for "valid and unique", let's do a quick unique check.)
      
      if (!_hasUniqueSolution(copyGrid, mode)) {
        grid[row][col] = backup; // Put it back if removing it makes it ambiguous
      }
      
      attempts--;
    }
    
    return grid;
  }
  
  static int _getAttemptsForDifficulty(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy: return 30;
      case Difficulty.medium: return 45;
      case Difficulty.hard: return 55;
      case Difficulty.expert: return 64;
    }
  }

  static bool _hasUniqueSolution(List<List<int>> grid, GameMode mode) {
    int solutions = 0;
    _solveCount(grid, mode, () {
      solutions++;
      return solutions > 1; // Stop if more than 1
    });
    return solutions == 1;
  }

  static bool _solveCount(List<List<int>> grid, GameMode mode, bool Function() onSolution) {
    for (int row = 0; row < _size; row++) {
      for (int col = 0; col < _size; col++) {
        if (grid[row][col] == 0) {
          for (int number = 1; number <= _size; number++) {
            if (_isValid(grid, row, col, number, mode)) {
              grid[row][col] = number;
              if (_solveCount(grid, mode, onSolution)) return true;
              grid[row][col] = 0;
            }
          }
          return false;
        }
      }
    }
    // Found a solution
    return onSolution();
  }

  static SudokuBoard _createBoardFromGrid(List<List<int?>> grid, Difficulty difficulty, GameMode mode) {
    final cells = <List<SudokuCell>>[];
    
    for (int row = 0; row < _size; row++) {
      final rowCells = <SudokuCell>[];
      for (int col = 0; col < _size; col++) {
        final value = grid[row][col];
        rowCells.add(SudokuCell(
          row: row,
          col: col,
          value: value,
          isGiven: value != null,
        ));
      }
      cells.add(rowCells);
    }
    
    return SudokuBoard(
      grid: cells,
      difficulty: difficulty,
      gameMode: mode,
      status: GameStatus.playing,
    );
  }
}
