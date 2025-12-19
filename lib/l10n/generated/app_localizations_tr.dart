// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Sudoku Master';

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String get difficultyExpert => 'Uzman';

  @override
  String get continueGame => 'Devam Et';

  @override
  String get newGame => 'Yeni Oyun';

  @override
  String get settings => 'Ayarlar';

  @override
  String get statistics => 'İstatistikler';

  @override
  String get howToPlay => 'Nasıl Oynanır';

  @override
  String get notes => 'Notlar';

  @override
  String get undo => 'Geri Al';

  @override
  String get clear => 'Sil';

  @override
  String get hint => 'İpucu';

  @override
  String get autoNote => 'Oto. Not';

  @override
  String get gameWon => 'Kazandın!';

  @override
  String get gameOver => 'Oyun Bitti';

  @override
  String get mistakes => 'Hatalar';

  @override
  String get time => 'Süre';

  @override
  String get theme => 'Tema';

  @override
  String get sound => 'Ses';

  @override
  String get haptics => 'Titreşim';

  @override
  String get language => 'Dil';

  @override
  String get selectDifficulty => 'Zorluk Seç';

  @override
  String get congratulations => 'Tebrikler!';

  @override
  String gameCompletedIn(String time) {
    return 'Oyunu $time sürede tamamladın';
  }

  @override
  String get newBestTime => 'Yeni En İyi Süre!';

  @override
  String get mainMenu => 'Ana Menü';

  @override
  String get restart => 'Yeniden Başlat';

  @override
  String get outOfMistakes => '3 hata yaptın. Oyun bitti.';

  @override
  String get themeOcean => 'Okyanus';

  @override
  String get themeForest => 'Orman';

  @override
  String get themeNight => 'Gece';

  @override
  String get themeSpace => 'Uzay';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themePaper => 'Kağıt';

  @override
  String get themeSunset => 'Gün Batımı';

  @override
  String get enableMistakeLimit => 'Hata Limiti (3)';

  @override
  String get showTimer => 'Süreyi Göster';

  @override
  String get resetProgress => 'İlerlemeyi Sıfırla';

  @override
  String get resetProgressConfirm =>
      'Tüm ilerlemeyi sıfırlamak istediğine emin misin?';

  @override
  String get cancel => 'İptal';

  @override
  String get yes => 'Evet';

  @override
  String get general => 'Genel';

  @override
  String get streak => 'Seri';

  @override
  String get difficultyBased => 'Zorluk Bazlı';

  @override
  String get achievements => 'Başarımlar';

  @override
  String get progression => 'Gelişim';

  @override
  String get completed => 'Tamamlanan';

  @override
  String get totalGames => 'Toplam Oyun';

  @override
  String get current => 'Mevcut';

  @override
  String get best => 'En İyi';

  @override
  String get noAchievements => 'Henüz başarım yok';

  @override
  String get noGameData => 'Henüz oyun verisi yok';

  @override
  String get back => 'Geri';

  @override
  String get next => 'İleri';

  @override
  String get finish => 'Tamamla';

  @override
  String get tutorialTitle1 => 'Sudoku Nedir?';

  @override
  String get tutorialDesc1 =>
      'Sudoku, 9x9 boyutunda bir ızgarada oynanan mantık tabanlı bir sayı yerleştirme oyunudur. Amaç, her hücreyi 1\'den 9\'a kadar rakamlarla doldurmaktır.';

  @override
  String get tutorialTitle2 => 'Satır Kuralı';

  @override
  String get tutorialDesc2 =>
      'Her satırda 1\'den 9\'a kadar olan rakamlar sadece bir kez yer almalıdır. Aynı satırda aynı rakam tekrar edemez.';

  @override
  String get tutorialTitle3 => 'Sütun Kuralı';

  @override
  String get tutorialDesc3 =>
      'Her sütunda 1\'den 9\'a kadar olan rakamlar sadece bir kez yer almalıdır. Aynı sütunda aynı rakam tekrar edemez.';

  @override
  String get tutorialTitle4 => 'Kutu Kuralı';

  @override
  String get tutorialDesc4 =>
      'Izgara, 3x3 boyutunda 9 küçük kutuya bölünmüştür. Her kutu içinde de 1\'den 9\'a kadar rakamlar benzersiz olmalıdır.';

  @override
  String get tutorialTitle5 => 'Kontroller';

  @override
  String get tutorialDesc5 =>
      'Bir hücreye dokunarak seçin, ardından sayı tuşlarını kullanarak rakam girin. Emin değilseniz \"Not Modu\"nu kullanarak olasılıkları not alabilirsiniz.';

  @override
  String get gameOverDesc =>
      'Çok fazla hata yaptınız. Tekrar denemek ister misiniz?';

  @override
  String rowCol(int row, int col) {
    return 'Satır: $row, Sütun: $col';
  }

  @override
  String get apply => 'Uygula';

  @override
  String get batterySaver => 'Pil Tasarrufu';

  @override
  String get batterySaverDesc =>
      'Pil ömrünü uzatmak için animasyonları azaltır';

  @override
  String get digitFirst => 'Önce Sayı';

  @override
  String get cellFirst => 'Önce Hücre';

  @override
  String get noteCorner => 'Köşe';

  @override
  String get noteCenter => 'Merkez';

  @override
  String get revealLogic => 'Mantığı Göster';

  @override
  String get revealAnswer => 'Cevabı Göster';

  @override
  String get oneHandedMode => 'Tek El Modu';

  @override
  String get oneHandedModeDesc => 'Kolay erişim için ızgarayı aşağı kaydırır';

  @override
  String get checkpointCreated => 'Kontrol Noktası Oluşturuldu';

  @override
  String get checkpointRestored => 'Kontrol Noktasına Dönüldü';

  @override
  String get createCheckpoint => 'Kontrol Noktası Oluştur';

  @override
  String get restoreCheckpoint => 'Kontrol Noktasına Dön';

  @override
  String get defaultDigitFirst => 'Varsayılan: Önce Sayı';

  @override
  String get defaultDigitFirstDesc => 'Yeni oyunlara Önce Sayı modunda başla';

  @override
  String get themeHighContrast => 'Yüksek Karşıtlık';

  @override
  String get gameModeClassic => 'Klasik';

  @override
  String get gameModeXSudoku => 'X-Sudoku';
}
