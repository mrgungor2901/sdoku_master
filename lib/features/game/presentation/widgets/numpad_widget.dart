import 'package:flutter/material.dart';

class NumpadWidget extends StatelessWidget {
  final Function(int) onNumberPressed;
  final Map<int, int> remainingNumbers;

  const NumpadWidget({
    super.key,
    required this.onNumberPressed,
    this.remainingNumbers = const {},
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(9, (index) {
          final number = index + 1;
          final count = remainingNumbers[number] ?? 9;
          final isCompleted = count <= 0;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 50,
                    child: FilledButton.tonal(
                      onPressed: isCompleted ? null : () => onNumberPressed(number),
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        backgroundColor: isCompleted ? Colors.transparent : Theme.of(context).colorScheme.surface,
                        foregroundColor: isCompleted ? Theme.of(context).disabledColor : Theme.of(context).colorScheme.primary,
                        elevation: 0,
                        side: BorderSide(
                          color: isCompleted ? Colors.transparent : Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        number.toString(),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: isCompleted ? Theme.of(context).disabledColor : Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isCompleted ? '' : count.toString(),
                    style: TextStyle(
                      fontSize: 10,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
