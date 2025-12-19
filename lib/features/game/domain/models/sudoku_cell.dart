import 'package:equatable/equatable.dart';

class SudokuCell extends Equatable {
  final int row;
  final int col;
  final int? value;
  final bool isGiven;
  final bool isError;
  final Set<int> candidates; // Center candidates
  final Set<int> cornerCandidates; // Corner candidates

  const SudokuCell({
    required this.row,
    required this.col,
    this.value,
    this.isGiven = false,
    this.isError = false,
    this.candidates = const {},
    this.cornerCandidates = const {},
  });

  SudokuCell copyWith({
    int? row,
    int? col,
    int? value,
    bool? isGiven,
    bool? isError,
    Set<int>? candidates,
    Set<int>? cornerCandidates,
  }) {
    return SudokuCell(
      row: row ?? this.row,
      col: col ?? this.col,
      value: value ?? this.value,
      isGiven: isGiven ?? this.isGiven,
      isError: isError ?? this.isError,
      candidates: candidates ?? this.candidates,
      cornerCandidates: cornerCandidates ?? this.cornerCandidates,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'row': row,
      'col': col,
      'value': value,
      'isGiven': isGiven,
      'isError': isError,
      'candidates': candidates.toList(),
      'cornerCandidates': cornerCandidates.toList(),
    };
  }

  factory SudokuCell.fromJson(Map<String, dynamic> json) {
    return SudokuCell(
      row: json['row'] as int,
      col: json['col'] as int,
      value: json['value'] as int?,
      isGiven: json['isGiven'] as bool? ?? false,
      isError: json['isError'] as bool? ?? false,
      candidates: (json['candidates'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toSet() ??
          const {},
      cornerCandidates: (json['cornerCandidates'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toSet() ??
          const {},
    );
  }

  @override
  List<Object?> get props => [row, col, value, isGiven, isError, candidates, cornerCandidates];
}
