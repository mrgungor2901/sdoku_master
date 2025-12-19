// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'سودوكو ماستر';

  @override
  String get difficultyEasy => 'سهل';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'صعب';

  @override
  String get difficultyExpert => 'خبير';

  @override
  String get continueGame => 'استئناف';

  @override
  String get newGame => 'لعبة جديدة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get statistics => 'الإحصائيات';

  @override
  String get howToPlay => 'كيف تلعب';

  @override
  String get notes => 'ملاحظات';

  @override
  String get undo => 'تراجع';

  @override
  String get clear => 'مسح';

  @override
  String get hint => 'تلميح';

  @override
  String get autoNote => 'ملاحظة تلقائية';

  @override
  String get gameWon => 'لقد فزت!';

  @override
  String get gameOver => 'انتهت اللعبة';

  @override
  String get mistakes => 'أخطاء';

  @override
  String get time => 'الوقت';

  @override
  String get theme => 'السمة';

  @override
  String get sound => 'الصوت';

  @override
  String get haptics => 'الاهتزاز';

  @override
  String get language => 'اللغة';

  @override
  String get selectDifficulty => 'اختر الصعوبة';

  @override
  String get congratulations => 'تهانينا!';

  @override
  String gameCompletedIn(String time) {
    return 'أكملت اللعبة في $time';
  }

  @override
  String get newBestTime => 'وقت قياسي جديد!';

  @override
  String get mainMenu => 'القائمة الرئيسية';

  @override
  String get restart => 'إعادة تشغيل';

  @override
  String get outOfMistakes => 'لقد ارتكبت 3 أخطاء. انتهت اللعبة.';

  @override
  String get themeOcean => 'محيط';

  @override
  String get themeForest => 'غابة';

  @override
  String get themeNight => 'ليل';

  @override
  String get themeSpace => 'فضاء';

  @override
  String get themeRetro => 'ريترو';

  @override
  String get themePaper => 'ورق';

  @override
  String get themeSunset => 'غروب';

  @override
  String get enableMistakeLimit => 'حد الأخطاء (3)';

  @override
  String get showTimer => 'إظهار المؤقت';

  @override
  String get resetProgress => 'إعادة تعيين التقدم';

  @override
  String get resetProgressConfirm =>
      'هل أنت متأكد أنك تريد إعادة تعيين كل التقدم؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get yes => 'نعم';

  @override
  String get general => 'عام';

  @override
  String get streak => 'تتابع';

  @override
  String get difficultyBased => 'حسب الصعوبة';

  @override
  String get achievements => 'الإنجازات';

  @override
  String get progression => 'التقدم';

  @override
  String get completed => 'مكتمل';

  @override
  String get totalGames => 'مجموع الألعاب';

  @override
  String get current => 'الحالي';

  @override
  String get best => 'الأفضل';

  @override
  String get noAchievements => 'لا توجد إنجازات بعد';

  @override
  String get noGameData => 'لا توجد بيانات للعبة بعد';

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get finish => 'إنهاء';

  @override
  String get tutorialTitle1 => 'ما هو سودوكو؟';

  @override
  String get tutorialDesc1 =>
      'سودوكو هي لعبة ألغاز تعتمد على المنطق وتُلعب على شبكة 9x9. الهدف هو ملء كل خلية بأرقام من 1 إلى 9.';

  @override
  String get tutorialTitle2 => 'قاعدة الصف';

  @override
  String get tutorialDesc2 =>
      'يجب أن يحتوي كل صف على الأرقام من 1 إلى 9 مرة واحدة فقط. لا يمكن تكرار أي رقم في نفس الصف.';

  @override
  String get tutorialTitle3 => 'قاعدة العمود';

  @override
  String get tutorialDesc3 =>
      'يجب أن يحتوي كل عمود على الأرقام من 1 إلى 9 مرة واحدة فقط. لا يمكن تكرار أي رقم في نفس العمود.';

  @override
  String get tutorialTitle4 => 'قاعدة المربع';

  @override
  String get tutorialDesc4 =>
      'تنقسم الشبكة إلى 9 مربعات صغيرة بحجم 3x3. يجب أن يحتوي كل مربع أيضًا على الأرقام من 1 إلى 9 بشكل فريد.';

  @override
  String get tutorialTitle5 => 'التحكم';

  @override
  String get tutorialDesc5 =>
      'اضغط على خلية لتحديدها، ثم استخدم لوحة الأرقام لإدخال رقم. إذا لم تكن متأكدًا، استخدم \'وضع الملاحظات\' لتدوين الاحتمالات.';

  @override
  String get gameOverDesc =>
      'لقد ارتكبت الكثير من الأخطاء. هل تريد المحاولة مرة أخرى؟';

  @override
  String rowCol(int row, int col) {
    return 'صف: $row, عمود: $col';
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
