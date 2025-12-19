import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Sudoku Master'**
  String get appTitle;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get difficultyExpert;

  /// No description provided for @continueGame.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueGame;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New Game'**
  String get newGame;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to Play'**
  String get howToPlay;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @autoNote.
  ///
  /// In en, this message translates to:
  /// **'Auto Note'**
  String get autoNote;

  /// No description provided for @gameWon.
  ///
  /// In en, this message translates to:
  /// **'You Won!'**
  String get gameWon;

  /// No description provided for @gameOver.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get gameOver;

  /// No description provided for @mistakes.
  ///
  /// In en, this message translates to:
  /// **'Mistakes'**
  String get mistakes;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get haptics;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @selectDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Select Difficulty'**
  String get selectDifficulty;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @gameCompletedIn.
  ///
  /// In en, this message translates to:
  /// **'You completed the game in {time}'**
  String gameCompletedIn(String time);

  /// No description provided for @newBestTime.
  ///
  /// In en, this message translates to:
  /// **'New Best Time!'**
  String get newBestTime;

  /// No description provided for @mainMenu.
  ///
  /// In en, this message translates to:
  /// **'Main Menu'**
  String get mainMenu;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @outOfMistakes.
  ///
  /// In en, this message translates to:
  /// **'You made 3 mistakes. Game Over.'**
  String get outOfMistakes;

  /// No description provided for @themeOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get themeOcean;

  /// No description provided for @themeForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get themeForest;

  /// No description provided for @themeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get themeNight;

  /// No description provided for @themeSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get themeSpace;

  /// No description provided for @themeRetro.
  ///
  /// In en, this message translates to:
  /// **'Retro'**
  String get themeRetro;

  /// No description provided for @themePaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get themePaper;

  /// No description provided for @themeSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get themeSunset;

  /// No description provided for @enableMistakeLimit.
  ///
  /// In en, this message translates to:
  /// **'Mistake Limit (3)'**
  String get enableMistakeLimit;

  /// No description provided for @showTimer.
  ///
  /// In en, this message translates to:
  /// **'Show Timer'**
  String get showTimer;

  /// No description provided for @resetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset Progress'**
  String get resetProgress;

  /// No description provided for @resetProgressConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset all progress?'**
  String get resetProgressConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @difficultyBased.
  ///
  /// In en, this message translates to:
  /// **'Difficulty Based'**
  String get difficultyBased;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @progression.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get progression;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @totalGames.
  ///
  /// In en, this message translates to:
  /// **'Total Games'**
  String get totalGames;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @best.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get best;

  /// No description provided for @noAchievements.
  ///
  /// In en, this message translates to:
  /// **'No achievements yet'**
  String get noAchievements;

  /// No description provided for @noGameData.
  ///
  /// In en, this message translates to:
  /// **'No game data yet'**
  String get noGameData;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @tutorialTitle1.
  ///
  /// In en, this message translates to:
  /// **'What is Sudoku?'**
  String get tutorialTitle1;

  /// No description provided for @tutorialDesc1.
  ///
  /// In en, this message translates to:
  /// **'Sudoku is a logic-based number placement puzzle played on a 9x9 grid. The goal is to fill each cell with digits from 1 to 9.'**
  String get tutorialDesc1;

  /// No description provided for @tutorialTitle2.
  ///
  /// In en, this message translates to:
  /// **'Row Rule'**
  String get tutorialTitle2;

  /// No description provided for @tutorialDesc2.
  ///
  /// In en, this message translates to:
  /// **'Each row must contain the numbers 1 through 9 exactly once. No number can be repeated in the same row.'**
  String get tutorialDesc2;

  /// No description provided for @tutorialTitle3.
  ///
  /// In en, this message translates to:
  /// **'Column Rule'**
  String get tutorialTitle3;

  /// No description provided for @tutorialDesc3.
  ///
  /// In en, this message translates to:
  /// **'Each column must contain the numbers 1 through 9 exactly once. No number can be repeated in the same column.'**
  String get tutorialDesc3;

  /// No description provided for @tutorialTitle4.
  ///
  /// In en, this message translates to:
  /// **'Box Rule'**
  String get tutorialTitle4;

  /// No description provided for @tutorialDesc4.
  ///
  /// In en, this message translates to:
  /// **'The grid is divided into 9 smaller 3x3 boxes. Each box must also contain the numbers 1 through 9 uniquely.'**
  String get tutorialDesc4;

  /// No description provided for @tutorialTitle5.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get tutorialTitle5;

  /// No description provided for @tutorialDesc5.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to select it, then use the number pad to enter a digit. If you\'re unsure, use \'Note Mode\' to jot down possibilities.'**
  String get tutorialDesc5;

  /// No description provided for @gameOverDesc.
  ///
  /// In en, this message translates to:
  /// **'You made too many mistakes. Would you like to try again?'**
  String get gameOverDesc;

  /// No description provided for @rowCol.
  ///
  /// In en, this message translates to:
  /// **'Row: {row}, Col: {col}'**
  String rowCol(int row, int col);

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @batterySaver.
  ///
  /// In en, this message translates to:
  /// **'Battery Saver'**
  String get batterySaver;

  /// No description provided for @batterySaverDesc.
  ///
  /// In en, this message translates to:
  /// **'Reduces animations to save battery'**
  String get batterySaverDesc;

  /// No description provided for @digitFirst.
  ///
  /// In en, this message translates to:
  /// **'Digit First'**
  String get digitFirst;

  /// No description provided for @cellFirst.
  ///
  /// In en, this message translates to:
  /// **'Cell First'**
  String get cellFirst;

  /// No description provided for @noteCorner.
  ///
  /// In en, this message translates to:
  /// **'Corner'**
  String get noteCorner;

  /// No description provided for @noteCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get noteCenter;

  /// No description provided for @revealLogic.
  ///
  /// In en, this message translates to:
  /// **'Reveal Logic'**
  String get revealLogic;

  /// No description provided for @revealAnswer.
  ///
  /// In en, this message translates to:
  /// **'Reveal Answer'**
  String get revealAnswer;

  /// No description provided for @oneHandedMode.
  ///
  /// In en, this message translates to:
  /// **'One-Handed Mode'**
  String get oneHandedMode;

  /// No description provided for @oneHandedModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Shifts the grid down for easier reach'**
  String get oneHandedModeDesc;

  /// No description provided for @checkpointCreated.
  ///
  /// In en, this message translates to:
  /// **'Checkpoint Created'**
  String get checkpointCreated;

  /// No description provided for @checkpointRestored.
  ///
  /// In en, this message translates to:
  /// **'Checkpoint Restored'**
  String get checkpointRestored;

  /// No description provided for @createCheckpoint.
  ///
  /// In en, this message translates to:
  /// **'Create Checkpoint'**
  String get createCheckpoint;

  /// No description provided for @restoreCheckpoint.
  ///
  /// In en, this message translates to:
  /// **'Restore Checkpoint'**
  String get restoreCheckpoint;

  /// No description provided for @defaultDigitFirst.
  ///
  /// In en, this message translates to:
  /// **'Default to Digit-First'**
  String get defaultDigitFirst;

  /// No description provided for @defaultDigitFirstDesc.
  ///
  /// In en, this message translates to:
  /// **'Start new games in Digit-First mode'**
  String get defaultDigitFirstDesc;

  /// No description provided for @themeHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High Contrast'**
  String get themeHighContrast;

  /// No description provided for @gameModeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get gameModeClassic;

  /// No description provided for @gameModeXSudoku.
  ///
  /// In en, this message translates to:
  /// **'X-Sudoku'**
  String get gameModeXSudoku;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'tr', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
