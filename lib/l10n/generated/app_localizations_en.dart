// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sudoku Master';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get difficultyExpert => 'Expert';

  @override
  String get continueGame => 'Continue';

  @override
  String get newGame => 'New Game';

  @override
  String get settings => 'Settings';

  @override
  String get statistics => 'Statistics';

  @override
  String get howToPlay => 'How to Play';

  @override
  String get notes => 'Notes';

  @override
  String get undo => 'Undo';

  @override
  String get clear => 'Clear';

  @override
  String get hint => 'Hint';

  @override
  String get autoNote => 'Auto Note';

  @override
  String get gameWon => 'You Won!';

  @override
  String get gameOver => 'Game Over';

  @override
  String get mistakes => 'Mistakes';

  @override
  String get time => 'Time';

  @override
  String get theme => 'Theme';

  @override
  String get sound => 'Sound';

  @override
  String get haptics => 'Haptics';

  @override
  String get language => 'Language';

  @override
  String get selectDifficulty => 'Select Difficulty';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String gameCompletedIn(String time) {
    return 'You completed the game in $time';
  }

  @override
  String get newBestTime => 'New Best Time!';

  @override
  String get mainMenu => 'Main Menu';

  @override
  String get restart => 'Restart';

  @override
  String get outOfMistakes => 'You made 3 mistakes. Game Over.';

  @override
  String get themeOcean => 'Ocean';

  @override
  String get themeForest => 'Forest';

  @override
  String get themeNight => 'Night';

  @override
  String get themeSpace => 'Space';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themePaper => 'Paper';

  @override
  String get themeSunset => 'Sunset';

  @override
  String get enableMistakeLimit => 'Mistake Limit (3)';

  @override
  String get showTimer => 'Show Timer';

  @override
  String get resetProgress => 'Reset Progress';

  @override
  String get resetProgressConfirm =>
      'Are you sure you want to reset all progress?';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get general => 'General';

  @override
  String get streak => 'Streak';

  @override
  String get difficultyBased => 'Difficulty Based';

  @override
  String get achievements => 'Achievements';

  @override
  String get progression => 'Progression';

  @override
  String get completed => 'Completed';

  @override
  String get totalGames => 'Total Games';

  @override
  String get current => 'Current';

  @override
  String get best => 'Best';

  @override
  String get noAchievements => 'No achievements yet';

  @override
  String get noGameData => 'No game data yet';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get finish => 'Finish';

  @override
  String get tutorialTitle1 => 'What is Sudoku?';

  @override
  String get tutorialDesc1 =>
      'Sudoku is a logic-based number placement puzzle played on a 9x9 grid. The goal is to fill each cell with digits from 1 to 9.';

  @override
  String get tutorialTitle2 => 'Row Rule';

  @override
  String get tutorialDesc2 =>
      'Each row must contain the numbers 1 through 9 exactly once. No number can be repeated in the same row.';

  @override
  String get tutorialTitle3 => 'Column Rule';

  @override
  String get tutorialDesc3 =>
      'Each column must contain the numbers 1 through 9 exactly once. No number can be repeated in the same column.';

  @override
  String get tutorialTitle4 => 'Box Rule';

  @override
  String get tutorialDesc4 =>
      'The grid is divided into 9 smaller 3x3 boxes. Each box must also contain the numbers 1 through 9 uniquely.';

  @override
  String get tutorialTitle5 => 'Controls';

  @override
  String get tutorialDesc5 =>
      'Tap a cell to select it, then use the number pad to enter a digit. If you\'re unsure, use \'Note Mode\' to jot down possibilities.';

  @override
  String get gameOverDesc =>
      'You made too many mistakes. Would you like to try again?';

  @override
  String rowCol(int row, int col) {
    return 'Row: $row, Col: $col';
  }

  @override
  String get apply => 'Apply';

  @override
  String get batterySaver => 'Battery Saver';

  @override
  String get batterySaverDesc => 'Reduces animations to save battery';

  @override
  String get digitFirst => 'Digit First';

  @override
  String get cellFirst => 'Cell First';

  @override
  String get noteCorner => 'Corner';

  @override
  String get noteCenter => 'Center';

  @override
  String get revealLogic => 'Reveal Logic';

  @override
  String get revealAnswer => 'Reveal Answer';

  @override
  String get oneHandedMode => 'One-Handed Mode';

  @override
  String get oneHandedModeDesc => 'Shifts the grid down for easier reach';

  @override
  String get checkpointCreated => 'Checkpoint Created';

  @override
  String get checkpointRestored => 'Checkpoint Restored';

  @override
  String get createCheckpoint => 'Create Checkpoint';

  @override
  String get restoreCheckpoint => 'Restore Checkpoint';

  @override
  String get defaultDigitFirst => 'Default to Digit-First';

  @override
  String get defaultDigitFirstDesc => 'Start new games in Digit-First mode';

  @override
  String get themeHighContrast => 'High Contrast';

  @override
  String get gameModeClassic => 'Classic';

  @override
  String get gameModeXSudoku => 'X-Sudoku';
}
