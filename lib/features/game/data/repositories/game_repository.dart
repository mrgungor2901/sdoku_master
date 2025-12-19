import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sudoku_master/features/game/domain/models/sudoku_board.dart';


class GameRepository {
  static const String _boardKey = 'saved_game_board';
  static const String _timerKey = 'saved_game_timer';
  static const String _difficultyKey = 'saved_game_difficulty';
  static const String _mistakesKey = 'saved_game_mistakes';

  /// Oyun durumunu kaydet
  Future<void> saveGame({
    required SudokuBoard board,
    required int elapsedSeconds,
    required int mistakes,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Board'u JSON'a çevir ve kaydet
    final boardJson = jsonEncode(board.toJson());
    await prefs.setString(_boardKey, boardJson);
    
    // Timer değerini kaydet
    await prefs.setInt(_timerKey, elapsedSeconds);
    
    // Difficulty'yi kaydet
    await prefs.setString(_difficultyKey, board.difficulty.name);

    // Hata sayısını kaydet
    await prefs.setInt(_mistakesKey, mistakes);
  }

  /// Kaydedilmiş oyun var mı kontrol et
  Future<bool> hasSavedGame() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_boardKey);
  }

  /// Kaydedilmiş oyunu yükle
  Future<SavedGameData?> loadGame() async {
    final prefs = await SharedPreferences.getInstance();
    
    final boardJson = prefs.getString(_boardKey);
    if (boardJson == null) return null;
    
    final elapsedSeconds = prefs.getInt(_timerKey) ?? 0;
    final mistakes = prefs.getInt(_mistakesKey) ?? 0;
    
    try {
      final boardMap = jsonDecode(boardJson) as Map<String, dynamic>;
      final board = SudokuBoard.fromJson(boardMap);
      
      return SavedGameData(
        board: board,
        elapsedSeconds: elapsedSeconds,
        mistakes: mistakes,
      );
    } catch (e) {
      // JSON parse hatası durumunda null döndür
      return null;
    }
  }

  /// Kaydedilmiş oyunu sil
  Future<void> clearSavedGame() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_boardKey);
    await prefs.remove(_timerKey);
    await prefs.remove(_difficultyKey);
    await prefs.remove(_mistakesKey);
  }
}

/// Kaydedilmiş oyun verisi
class SavedGameData {
  final SudokuBoard board;
  final int elapsedSeconds;
  final int mistakes;

  SavedGameData({
    required this.board,
    required this.elapsedSeconds,
    required this.mistakes,
  });
}
