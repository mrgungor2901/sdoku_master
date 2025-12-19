import 'package:sudoku_master/features/game/domain/models/sudoku_board.dart';

import '../../domain/models/hint.dart';

class HintService {
  /// Bir sonraki en basit hamleyi bul
  static Hint? findHint(SudokuBoard board) {
    // 1. Naked Single stratejisi: Sadece bir aday sayısı olan boş hücre
    final nakedSingle = _findNakedSingle(board);
    if (nakedSingle != null) return nakedSingle;

    // 2. Hidden Single stratejisi: Bir satır/sütun/kutuda sadece bir hücreye yerleşebilen sayı
    final hiddenSingle = _findHiddenSingle(board);
    if (hiddenSingle != null) return hiddenSingle;

    // 3. Basit mantık: İlk boş hücrenin doğru değerini bul
    return _findSimpleHint(board);
  }

  /// Naked Single: Sadece bir aday olan hücre
  static Hint? _findNakedSingle(SudokuBoard board) {
    for (int row = 0; row < 9; row++) {
      for (int col = 0; col < 9; col++) {
        final cell = board.grid[row][col];
        if (cell.value == null && !cell.isGiven) {
          final candidates = _getCandidates(board, row, col);
          if (candidates.length == 1) {
            return Hint(
              row: row,
              col: col,
              value: candidates.first,
              type: HintType.nakedSingle,
              regionDescription: 'Bu hücreye dikkat et (Satır ${row + 1}, Sütun ${col + 1})',
              logicDescription: 'Bu hücre için sadece ${candidates.first} sayısı mümkün. Diğer tüm sayılar satır, sütun veya kutu tarafından engelleniyor.',
              highlightCells: [],
            );
          }
        }
      }
    }
    return null;
  }

  /// Hidden Single: Bir bölgede sadece bir hücreye yerleşebilen sayı
  static Hint? _findHiddenSingle(SudokuBoard board) {
    // Satırları kontrol et
    for (int row = 0; row < 9; row++) {
      for (int num = 1; num <= 9; num++) {
        final possibleCols = <int>[];
        for (int col = 0; col < 9; col++) {
          final cell = board.grid[row][col];
          if (cell.value == null && _getCandidates(board, row, col).contains(num)) {
            possibleCols.add(col);
          }
        }
        if (possibleCols.length == 1) {
          return Hint(
            row: row,
            col: possibleCols.first,
            value: num,
            type: HintType.hiddenSingle,
            regionDescription: '${row + 1}. Satıra dikkat et',
            logicDescription: 'Bu satırda $num sayısı sadece bu hücreye yerleşebilir.',
            highlightCells: List.generate(9, (c) => (row, c)),
          );
        }
      }
    }

    // Sütunları kontrol et
    for (int col = 0; col < 9; col++) {
      for (int num = 1; num <= 9; num++) {
        final possibleRows = <int>[];
        for (int row = 0; row < 9; row++) {
          final cell = board.grid[row][col];
          if (cell.value == null && _getCandidates(board, row, col).contains(num)) {
            possibleRows.add(row);
          }
        }
        if (possibleRows.length == 1) {
          return Hint(
            row: possibleRows.first,
            col: col,
            value: num,
            type: HintType.hiddenSingle,
            regionDescription: '${col + 1}. Sütuna dikkat et',
            logicDescription: 'Bu sütunda $num sayısı sadece bu hücreye yerleşebilir.',
            highlightCells: List.generate(9, (r) => (r, col)),
          );
        }
      }
    }

    return null;
  }

  /// Basit ipucu: İlk boş hücrenin doğru değerini bul
  static Hint? _findSimpleHint(SudokuBoard board) {
    for (int row = 0; row < 9; row++) {
      for (int col = 0; col < 9; col++) {
        final cell = board.grid[row][col];
        if (cell.value == null && !cell.isGiven) {
          final candidates = _getCandidates(board, row, col);
          if (candidates.isNotEmpty) {
            return Hint(
              row: row,
              col: col,
              value: candidates.first,
              type: HintType.simple,
              regionDescription: 'Bu hücreye bir göz at',
              logicDescription: 'Bu hücreye ${candidates.first} yerleştirilebilir.',
              highlightCells: [],
            );
          }
        }
      }
    }
    return null;
  }

  /// Bir hücre için geçerli aday sayıları
  static Set<int> _getCandidates(SudokuBoard board, int row, int col) {
    final candidates = <int>{1, 2, 3, 4, 5, 6, 7, 8, 9};

    // Satırdaki sayıları çıkar
    for (int c = 0; c < 9; c++) {
      final value = board.grid[row][c].value;
      if (value != null) candidates.remove(value);
    }

    // Sütundaki sayıları çıkar
    for (int r = 0; r < 9; r++) {
      final value = board.grid[r][col].value;
      if (value != null) candidates.remove(value);
    }

    // 3x3 kutudaki sayıları çıkar
    final boxRow = row - row % 3;
    final boxCol = col - col % 3;
    for (int r = 0; r < 3; r++) {
      for (int c = 0; c < 3; c++) {
        final value = board.grid[boxRow + r][boxCol + c].value;
        if (value != null) candidates.remove(value);
      }
    }

    return candidates;
  }
}
