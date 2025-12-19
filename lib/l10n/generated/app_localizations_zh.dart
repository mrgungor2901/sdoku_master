// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '数独大师';

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyMedium => '中等';

  @override
  String get difficultyHard => '困难';

  @override
  String get difficultyExpert => '专家';

  @override
  String get continueGame => '继续游戏';

  @override
  String get newGame => '新游戏';

  @override
  String get settings => '设置';

  @override
  String get statistics => '统计';

  @override
  String get howToPlay => '玩法说明';

  @override
  String get notes => '笔记';

  @override
  String get undo => '撤销';

  @override
  String get clear => '清除';

  @override
  String get hint => '提示';

  @override
  String get autoNote => '自动笔记';

  @override
  String get gameWon => '你赢了！';

  @override
  String get gameOver => '游戏结束';

  @override
  String get mistakes => '错误';

  @override
  String get time => '时间';

  @override
  String get theme => '主题';

  @override
  String get sound => '声音';

  @override
  String get haptics => '触觉反馈';

  @override
  String get language => '语言';

  @override
  String get selectDifficulty => '选择难度';

  @override
  String get congratulations => '恭喜！';

  @override
  String gameCompletedIn(String time) {
    return '你用 $time 完成了游戏';
  }

  @override
  String get newBestTime => '新最佳时间！';

  @override
  String get mainMenu => '主菜单';

  @override
  String get restart => '重新开始';

  @override
  String get outOfMistakes => '你犯了3个错误。游戏结束。';

  @override
  String get themeOcean => '海洋';

  @override
  String get themeForest => '森林';

  @override
  String get themeNight => '夜晚';

  @override
  String get themeSpace => '太空';

  @override
  String get themeRetro => '复古';

  @override
  String get themePaper => '纸张';

  @override
  String get themeSunset => '日落';

  @override
  String get enableMistakeLimit => '错误限制 (3)';

  @override
  String get showTimer => '显示计时器';

  @override
  String get resetProgress => '重置进度';

  @override
  String get resetProgressConfirm => '你确定要重置所有进度吗？';

  @override
  String get cancel => '取消';

  @override
  String get yes => '是';

  @override
  String get general => '常规';

  @override
  String get streak => '连胜';

  @override
  String get difficultyBased => '基于难度';

  @override
  String get achievements => '成就';

  @override
  String get progression => '进度';

  @override
  String get completed => '已完成';

  @override
  String get totalGames => '总游戏数';

  @override
  String get current => '当前';

  @override
  String get best => '最佳';

  @override
  String get noAchievements => '暂无成就';

  @override
  String get noGameData => '暂无游戏数据';

  @override
  String get back => '返回';

  @override
  String get next => '下一步';

  @override
  String get finish => '完成';

  @override
  String get tutorialTitle1 => '什么是数独？';

  @override
  String get tutorialDesc1 => '数独是一种基于逻辑的数字填充游戏，在9x9的网格上进行。目标是用1到9的数字填充每个单元格。';

  @override
  String get tutorialTitle2 => '行规则';

  @override
  String get tutorialDesc2 => '每一行必须包含1到9的数字，且每个数字只能出现一次。同一行中不能有重复的数字。';

  @override
  String get tutorialTitle3 => '列规则';

  @override
  String get tutorialDesc3 => '每一列必须包含1到9的数字，且每个数字只能出现一次。同一列中不能有重复的数字。';

  @override
  String get tutorialTitle4 => '宫规则';

  @override
  String get tutorialDesc4 => '网格被分为9个3x3的小宫。每个宫内也必须包含1到9的数字，且不能重复。';

  @override
  String get tutorialTitle5 => '操作控制';

  @override
  String get tutorialDesc5 => '点击单元格选中，然后使用数字键盘输入数字。如果不确定，可以使用“笔记模式”记录可能性。';

  @override
  String get gameOverDesc => '你犯了太多错误。想再试一次吗？';

  @override
  String rowCol(int row, int col) {
    return '行: $row, 列: $col';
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
