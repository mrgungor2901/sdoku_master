import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../domain/models/sudoku_cell.dart';

class SudokuCellWidget extends HookConsumerWidget {
  final SudokuCell cell;
  final bool isSelected;
  final bool isRelated;
  final bool isHighlightedNumber;
  final VoidCallback onTap;

  const SudokuCellWidget({
    super.key,
    required this.cell,
    required this.isSelected,
    required this.isRelated,
    this.isHighlightedNumber = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color backgroundColor = colorScheme.surface;
    if (cell.isError) {
      backgroundColor = colorScheme.errorContainer;
    } else if (isSelected) {
      backgroundColor = colorScheme.primaryContainer;
    } else if (isHighlightedNumber) {
      backgroundColor = colorScheme.tertiaryContainer;
    } else if (isRelated) {
      backgroundColor = colorScheme.surfaceContainerHighest.withValues(alpha: 0.5);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(
            color: isSelected 
                ? colorScheme.primary 
                : colorScheme.outline.withValues(alpha: 0.2),
            width: isSelected ? 2.0 : 0.5,
          ),
        ),
        child: Stack(
          children: [
            if (cell.value != null)
              Center(
                child: Text(
                  cell.value.toString(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: cell.isError
                        ? colorScheme.error
                        : cell.isGiven
                            ? colorScheme.onSurface
                            : isHighlightedNumber 
                                ? colorScheme.onTertiaryContainer
                                : colorScheme.primary,
                    fontWeight: cell.isGiven ? FontWeight.w900 : FontWeight.w500,
                  ),
                ).animate(key: ValueKey(cell.value))
                 .scale(duration: 200.ms, curve: Curves.easeOutBack)
                 .fadeIn(duration: 200.ms),
              ),
               
            // Unified Candidates (3x3 Grid)
            if (cell.value == null && (cell.candidates.isNotEmpty || cell.cornerCandidates.isNotEmpty))
              Padding(
                padding: const EdgeInsets.all(1.0),
                child: GridView.count(
                  crossAxisCount: 3,
                  physics: const NeverScrollableScrollPhysics(),
                  children: List.generate(9, (index) {
                    final num = index + 1;
                    final isCorner = cell.cornerCandidates.contains(num);
                    final isCenter = cell.candidates.contains(num);
                    
                    if (!isCorner && !isCenter) return const SizedBox();

                    return Center(
                      child: Text(
                        num.toString(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 9, // Slightly larger for better visibility
                          color: isCenter ? colorScheme.primary : colorScheme.secondary,
                          fontWeight: FontWeight.w900, // Bold for visibility
                        ),
                      ),
                    );
                  }),
                ),
              ),
          ],
        ),
      ).animate(target: cell.isError ? 1 : 0)
       .shake(duration: 400.ms, hz: 4, curve: Curves.easeInOutCubic),
    );
  }
}
