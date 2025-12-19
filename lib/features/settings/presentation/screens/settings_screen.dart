import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/settings_controller.dart';
import '../../../statistics/presentation/providers/statistics_provider.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:sudoku_master/l10n/generated/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.settings),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          _buildSectionHeader(context, AppLocalizations.of(context)!.theme),
          _buildPaletteSelector(context, settingsState.selectedPalette, settingsController),
          
          const Divider(),
          _buildSectionHeader(context, AppLocalizations.of(context)!.language),
          _buildLanguageSelector(context, settingsState.locale, settingsController),

          const Divider(),
          _buildSectionHeader(context, 'Oyun'), // TODO: Add to ARB if missing or use generic 'Game'
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.enableMistakeLimit),
            subtitle: Text(AppLocalizations.of(context)!.outOfMistakes),
            value: settingsState.enableMistakeLimit,
            onChanged: (value) => settingsController.toggleMistakeLimit(),
            secondary: Icon(
              Icons.warning_amber_rounded,
              color: settingsState.enableMistakeLimit ? colorScheme.error : colorScheme.outline,
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.batterySaver),
            subtitle: Text(AppLocalizations.of(context)!.batterySaverDesc),
            value: settingsState.isBatterySaverEnabled,
            onChanged: (value) => settingsController.toggleBatterySaver(),
            secondary: Icon(
              Icons.battery_saver,
              color: settingsState.isBatterySaverEnabled ? colorScheme.primary : colorScheme.outline,
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.oneHandedMode),
            subtitle: Text(AppLocalizations.of(context)!.oneHandedModeDesc),
            value: settingsState.isOneHandedMode,
            onChanged: (value) => settingsController.toggleOneHandedMode(),
             secondary: Icon(
              Icons.smartphone, // Or another icon
              color: settingsState.isOneHandedMode ? colorScheme.primary : colorScheme.outline,
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.showTimer),
            subtitle: const Text(''), // Subtitle can be removed or localized
            value: settingsState.showTimer,
            onChanged: (value) => settingsController.toggleTimer(),
            secondary: Icon(
              Icons.timer_outlined,
              color: settingsState.showTimer ? colorScheme.primary : colorScheme.outline,
            ),
          ),

          const Divider(),
          _buildSectionHeader(context, AppLocalizations.of(context)!.sound),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.sound),
            subtitle: const Text(''),
            value: settingsState.isSoundEnabled,
            onChanged: (value) => settingsController.toggleSound(),
            secondary: Icon(
              settingsState.isSoundEnabled ? Icons.volume_up : Icons.volume_off,
              color: settingsState.isSoundEnabled ? colorScheme.primary : colorScheme.outline,
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.haptics),
            subtitle: const Text(''),
            value: settingsState.isHapticsEnabled,
            onChanged: (value) => settingsController.toggleHaptics(),
            secondary: Icon(
              settingsState.isHapticsEnabled ? Icons.vibration : Icons.smartphone,
              color: settingsState.isHapticsEnabled ? colorScheme.primary : colorScheme.outline,
            ),
          ),

          const Divider(),
          _buildSectionHeader(context, AppLocalizations.of(context)!.statistics), // Using 'Statistics' as header or 'Data'
          ListTile(
            leading: Icon(Icons.delete_outline, color: colorScheme.error),
            title: Text(AppLocalizations.of(context)!.resetProgress, style: TextStyle(color: colorScheme.error)),
            subtitle: const Text(''),
            onTap: () => _showResetConfirmation(context, ref),
          ),

          const Divider(),
          _buildSectionHeader(context, 'Hakkında'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Sudoku Master'),
            subtitle: Text('v1.0.0'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPaletteSelector(BuildContext context, AppPalette currentPalette, SettingsController controller) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: AppPalette.values.length,
        itemBuilder: (context, index) {
          final palette = AppPalette.values[index];
          final isSelected = palette == currentPalette;
          final colorScheme = Theme.of(context).colorScheme;
          
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              onTap: () => controller.setPalette(palette),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 80,
                decoration: BoxDecoration(
                  color: isSelected ? colorScheme.primaryContainer : colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? colorScheme.primary : colorScheme.outline.withValues(alpha: 0.2),
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      AppTheme.getPaletteIcon(palette),
                      color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getPaletteName(context, palette),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLanguageSelector(BuildContext context, Locale currentLocale, SettingsController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: 'en', label: Text('EN')),
          ButtonSegment(value: 'tr', label: Text('TR')),
          ButtonSegment(value: 'ar', label: Text('AR')),
          ButtonSegment(value: 'zh', label: Text('ZH')),
        ],
        selected: {currentLocale.languageCode},
        onSelectionChanged: (Set<String> newSelection) {
          controller.setLocale(Locale(newSelection.first));
        },
        showSelectedIcon: false,
      ),
    );
  }

  String _getPaletteName(BuildContext context, AppPalette palette) {
    switch (palette) {
      case AppPalette.ocean:
        return AppLocalizations.of(context)!.themeOcean;
      case AppPalette.forest:
        return AppLocalizations.of(context)!.themeForest;
      case AppPalette.night:
        return AppLocalizations.of(context)!.themeNight;
      case AppPalette.space:
        return AppLocalizations.of(context)!.themeSpace;
      case AppPalette.retro:
        return AppLocalizations.of(context)!.themeRetro;
      case AppPalette.paper:
        return AppLocalizations.of(context)!.themePaper;
      case AppPalette.sunset:
        return AppLocalizations.of(context)!.themeSunset;
      case AppPalette.highContrast:
        return AppLocalizations.of(context)!.themeHighContrast;
    }
  }

  void _showResetConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.resetProgressConfirm),
        content: const Text(''),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          FilledButton(
            onPressed: () {
              ref.read(statisticsProvider.notifier).resetStats();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Reset Successful')), // TODO: Localize
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: Text(AppLocalizations.of(context)!.yes),
          ),
        ],
      ),
    );
  }
}
