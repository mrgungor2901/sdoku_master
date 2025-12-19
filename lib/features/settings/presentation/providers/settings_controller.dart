import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:equatable/equatable.dart';
import 'package:vibration/vibration.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/audio/sound_manager.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final AppPalette selectedPalette;
  final bool isSoundEnabled;
  final bool isHapticsEnabled;
  final bool enableMistakeLimit;
  final bool showTimer;
  final bool isBatterySaverEnabled;
  final bool isOneHandedMode;
  final bool defaultDigitFirst;
  final Locale locale;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.selectedPalette = AppPalette.ocean,
    this.isSoundEnabled = true,
    this.isHapticsEnabled = true,
    this.enableMistakeLimit = true,
    this.showTimer = true,
    this.isBatterySaverEnabled = false,
    this.isOneHandedMode = false,
    this.defaultDigitFirst = false,
    this.locale = const Locale('en'),
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    AppPalette? selectedPalette,
    bool? isSoundEnabled,
    bool? isHapticsEnabled,
    bool? enableMistakeLimit,
    bool? showTimer,
    bool? isBatterySaverEnabled,
    bool? isOneHandedMode,
    bool? defaultDigitFirst,
    Locale? locale,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      selectedPalette: selectedPalette ?? this.selectedPalette,
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
      isHapticsEnabled: isHapticsEnabled ?? this.isHapticsEnabled,
      enableMistakeLimit: enableMistakeLimit ?? this.enableMistakeLimit,
      showTimer: showTimer ?? this.showTimer,
      isBatterySaverEnabled: isBatterySaverEnabled ?? this.isBatterySaverEnabled,
      isOneHandedMode: isOneHandedMode ?? this.isOneHandedMode,
      defaultDigitFirst: defaultDigitFirst ?? this.defaultDigitFirst,
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object?> get props => [
        themeMode,
        selectedPalette,
        isSoundEnabled,
        isHapticsEnabled,
        enableMistakeLimit,
        showTimer,
        isBatterySaverEnabled,
        isOneHandedMode,
        defaultDigitFirst,
        locale,
      ];
}

class SettingsController extends StateNotifier<SettingsState> {
  final Ref ref;
  static const _themeKey = 'theme_mode';
  static const _paletteKey = 'palette_mode';
  static const _soundKey = 'sound_enabled';
  static const _hapticsKey = 'haptics_enabled';
  static const _mistakeLimitKey = 'mistake_limit_enabled';
  static const _timerKey = 'timer_visible';
  static const _batterySaverKey = 'battery_saver_enabled';
  static const _oneHandedKey = 'one_handed_mode_enabled';
  static const _defaultDigitFirstKey = 'default_digit_first_enabled';
  static const _localeKey = 'locale_code';

  SettingsController(this.ref) : super(const SettingsState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeKey) ?? 0;
    final paletteIndex = prefs.getInt(_paletteKey) ?? 0;
    final isSoundEnabled = prefs.getBool(_soundKey) ?? true;
    final isHapticsEnabled = prefs.getBool(_hapticsKey) ?? true;
    final enableMistakeLimit = prefs.getBool(_mistakeLimitKey) ?? true;
    final showTimer = prefs.getBool(_timerKey) ?? true;
    final isBatterySaverEnabled = prefs.getBool(_batterySaverKey) ?? false;
    final isOneHandedMode = prefs.getBool(_oneHandedKey) ?? false;
    final defaultDigitFirst = prefs.getBool(_defaultDigitFirstKey) ?? false;
    final localeCode = prefs.getString(_localeKey) ?? 'en';

    state = state.copyWith(
      themeMode: ThemeMode.values[themeIndex],
      selectedPalette: AppPalette.values[paletteIndex],
      isSoundEnabled: isSoundEnabled,
      isHapticsEnabled: isHapticsEnabled,
      enableMistakeLimit: enableMistakeLimit,
      showTimer: showTimer,
      isBatterySaverEnabled: isBatterySaverEnabled,
      isOneHandedMode: isOneHandedMode,
      defaultDigitFirst: defaultDigitFirst,
      locale: Locale(localeCode),
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, mode.index);
  }

  Future<void> setPalette(AppPalette palette) async {
    state = state.copyWith(selectedPalette: palette);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_paletteKey, palette.index);
  }

  Future<void> toggleSound() async {
    final newValue = !state.isSoundEnabled;
    state = state.copyWith(isSoundEnabled: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_soundKey, newValue);

    // Sadece açıldığında ses çal
    if (newValue) {
      ref.read(soundManagerProvider).playSuccess();
    }
  }

  Future<void> toggleHaptics() async {
    final newValue = !state.isHapticsEnabled;
    state = state.copyWith(isHapticsEnabled: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hapticsKey, newValue);

    // Sadece açıldığında titret
    if (newValue) {
      if (await Vibration.hasVibrator()) {
        Vibration.vibrate(duration: 200);
      } else {
        HapticFeedback.mediumImpact();
      }
    }
  }

  Future<void> toggleMistakeLimit() async {
    final newValue = !state.enableMistakeLimit;
    state = state.copyWith(enableMistakeLimit: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_mistakeLimitKey, newValue);
  }

  Future<void> toggleTimer() async {
    final newValue = !state.showTimer;
    state = state.copyWith(showTimer: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_timerKey, newValue);
  }

  Future<void> toggleBatterySaver() async {
    final newValue = !state.isBatterySaverEnabled;
    state = state.copyWith(isBatterySaverEnabled: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_batterySaverKey, newValue);
  }

  Future<void> toggleOneHandedMode() async {
    final newValue = !state.isOneHandedMode;
    state = state.copyWith(isOneHandedMode: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_oneHandedKey, newValue);
  }

  Future<void> toggleDefaultDigitFirst() async {
    final newValue = !state.defaultDigitFirst;
    state = state.copyWith(defaultDigitFirst: newValue);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_defaultDigitFirstKey, newValue);
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
  }
}

final settingsControllerProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) {
  return SettingsController(ref);
});
