import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../features/settings/presentation/providers/settings_controller.dart';
import 'app_theme.dart';

class ThemedBackground extends ConsumerWidget {
  final Widget child;

  const ThemedBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);
    final palette = settingsState.selectedPalette;

    if (settingsState.isBatterySaverEnabled) {
      return child;
    }

    if (palette == AppPalette.space) {
      return CustomPaint(
        painter: const StarPainter(),
        child: child,
      );
    } else if (palette == AppPalette.paper) {
      return CustomPaint(
        painter: const GridPainter(),
        child: child,
      );
    }

    return child;
  }
}

class StarPainter extends CustomPainter {
  const StarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(42); // Fixed seed for consistent stars
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.6);

    for (int i = 0; i < 100; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 1.5;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
    
    // Some brighter stars
    final brightPaint = Paint()..color = Colors.cyanAccent.withValues(alpha: 0.8);
    for (int i = 0; i < 20; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 2.0 + 0.5;
      canvas.drawCircle(Offset(x, y), radius, brightPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GridPainter extends CustomPainter {
  const GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB0BEC5).withValues(alpha: 0.3) // Blue Grey Light
      ..strokeWidth = 1.0;

    const double gridSize = 20.0;

    // Vertical lines
    for (double x = 0; x < size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines
    for (double y = 0; y < size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
