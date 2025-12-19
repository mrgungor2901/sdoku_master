import 'package:equatable/equatable.dart';
import 'package:sudoku_master/features/game/domain/models/sudoku_cell.dart';
import 'package:sudoku_master/features/game/domain/models/game_enums.dart';

class SudokuBoard extends Equatable {
  final List<List<SudokuCell>> grid;
  final GameStatus status;
  final Difficulty difficulty;
  final GameMode gameMode;

  const SudokuBoard({
    required this.grid,
    this.status = GameStatus.playing,
    this.difficulty = Difficulty.medium,
    this.gameMode = GameMode.classic,
  });

  SudokuBoard copyWith({
    List<List<SudokuCell>>? grid,
    GameStatus? status,
    Difficulty? difficulty,
    GameMode? gameMode,
  }) {
    return SudokuBoard(
      grid: grid ?? this.grid,
      status: status ?? this.status,
      difficulty: difficulty ?? this.difficulty,
      gameMode: gameMode ?? this.gameMode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'grid': grid.map((row) => row.map((cell) => cell.toJson()).toList()).toList(),
      'status': status.name,
      'difficulty': difficulty.name,
      'gameMode': gameMode.name,
    };
  }

  factory SudokuBoard.fromJson(Map<String, dynamic> json) {
    return SudokuBoard(
      grid: (json['grid'] as List<dynamic>)
          .map((row) => (row as List<dynamic>)
              .map((cell) => SudokuCell.fromJson(cell as Map<String, dynamic>))
              .toList())
          .toList(),
      status: GameStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => GameStatus.playing,
      ),
      difficulty: Difficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => Difficulty.medium,
      ),
      gameMode: GameMode.values.firstWhere(
        (e) => e.name == json['gameMode'],
        orElse: () => GameMode.classic,
      ),
    );
  }

  @override
  List<Object?> get props => [grid, status, difficulty, gameMode];
}