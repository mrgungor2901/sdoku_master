import 'package:sudoku_master/features/game/domain/models/sudoku_board.dart';

import '../models/hint.dart';

class SudokuSolver {
  static Hint? findHint(SudokuBoard board) {
    // 1. Check for Naked Singles (Cells with only one possible candidate)
    final hint = _findNakedSingle(board);
    if (hint != null) return hint;

    // Add more advanced techniques here (Hidden Singles, Pairs, etc.)
    
    return null;
  }

  static Hint? _findNakedSingle(SudokuBoard board) {
    for (int row = 0; row < 9; row++) {
      for (int col = 0; col < 9; col++) {
        final cell = board.grid[row][col];
        if (cell.value != null) continue;

        final candidates = _getPossibleValues(board, row, col);
        if (candidates.length == 1) {
          final value = candidates.first;
          return Hint(
            row: row,
            col: col,
            value: value,
            type: HintType.nakedSingle,
            regionDescription: "Look at this cell (Row ${row + 1}, Col ${col + 1})",
            logicDescription: "Naked Single: This cell can only be $value because all other numbers are present in the row, column, or box.",
            highlightCells: [(row, col)],
          );
        }
      }
    }
    return null;
  }

  static Set<int> _getPossibleValues(SudokuBoard board, int row, int col) {
    final possible = {1, 2, 3, 4, 5, 6, 7, 8, 9};

    // Remove row values
    for (int c = 0; c < 9; c++) {
      possible.remove(board.grid[row][c].value);
    }

    // Remove col values
    for (int r = 0; r < 9; r++) {
      possible.remove(board.grid[r][col].value);
    }

    // Remove box values
    final boxRow = row - row % 3;
    final boxCol = col - col % 3;
    for (int r = 0; r < 3; r++) {
      for (int c = 0; c < 3; c++) {
        possible.remove(board.grid[boxRow + r][boxCol + c].value);
      }
    }

    return possible;
  }
}
