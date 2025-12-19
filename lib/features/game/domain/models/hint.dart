import 'package:equatable/equatable.dart';

enum HintType {
  nakedSingle,
  hiddenSingle,
  simple
}

class Hint extends Equatable {
  final int row;
  final int col;
  final int value;
  final HintType type;
  final String regionDescription; // "Look at Row 5"
  final String logicDescription; // "Only 5 can go here..."
  final List<(int, int)> highlightCells;

  const Hint({
    required this.row,
    required this.col,
    required this.value,
    required this.type,
    required this.regionDescription,
    required this.logicDescription,
    this.highlightCells = const [],
  });

  @override
  List<Object?> get props => [row, col, value, type, regionDescription, logicDescription, highlightCells];
}
