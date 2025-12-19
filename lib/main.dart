import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sudoku_master/core/theme/app_theme.dart';
import 'package:sudoku_master/features/settings/presentation/providers/settings_controller.dart';

import 'package:sudoku_master/features/menu/presentation/screens/menu_screen.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sudoku_master/l10n/generated/app_localizations.dart';

void main() {
  runApp(const ProviderScope(child: SudokuMasterApp()));
}

class SudokuMasterApp extends ConsumerWidget {
  const SudokuMasterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sudoku Master',
      theme: AppTheme.getTheme(settingsState.selectedPalette),
      locale: settingsState.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('tr'), // Turkish
        Locale('ar'), // Arabic
        Locale('zh'), // Chinese
      ],
      home: const MenuScreen(),
    );
  }
}


