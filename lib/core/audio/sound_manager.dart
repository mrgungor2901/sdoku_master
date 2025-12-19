import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../features/settings/presentation/providers/settings_controller.dart';

final soundManagerProvider = Provider<SoundManager>((ref) {
  final settingsState = ref.watch(settingsControllerProvider);
  final soundManager = SoundManager(isSoundEnabled: settingsState.isSoundEnabled);
  ref.onDispose(soundManager.dispose);
  return soundManager;
});

class SoundManager {
  final bool isSoundEnabled;
  final AudioPlayer _clickPlayer = AudioPlayer();
  final AudioPlayer _successPlayer = AudioPlayer();
  final AudioPlayer _errorPlayer = AudioPlayer();
  final AudioPlayer _winPlayer = AudioPlayer();

  SoundManager({required this.isSoundEnabled}) {
    _initPlayers();
  }

  Future<void> _initPlayers() async {
    // Web platformunda ön yükleme veya mod ayarı hatalara neden olabilir
    // Bu yüzden sadece gerekli ayarları yapıyoruz
    try {
      await Future.wait([
        _clickPlayer.setReleaseMode(ReleaseMode.stop),
        _successPlayer.setReleaseMode(ReleaseMode.stop),
        _errorPlayer.setReleaseMode(ReleaseMode.stop),
        _winPlayer.setReleaseMode(ReleaseMode.stop),
      ]);
    } catch (e) {
      debugPrint('SoundManager init error: $e');
    }
  }

  Future<void> playClick() async {
    if (!isSoundEnabled) return;
    try {
      if (_clickPlayer.state == PlayerState.playing) {
        await _clickPlayer.stop();
      }
      await _clickPlayer.play(AssetSource('audio/click.mp3'));
    } catch (e) {
      debugPrint('Error playing click sound: $e');
    }
  }

  Future<void> playSuccess() async {
    if (!isSoundEnabled) return;
    try {
      if (_successPlayer.state == PlayerState.playing) {
        await _successPlayer.stop();
      }
      await _successPlayer.play(AssetSource('audio/success.mp3'));
    } catch (e) {
      debugPrint('Error playing success sound: $e');
    }
  }

  Future<void> playError() async {
    if (!isSoundEnabled) return;
    try {
      if (_errorPlayer.state == PlayerState.playing) {
        await _errorPlayer.stop();
      }
      await _errorPlayer.play(AssetSource('audio/error.mp3'));
    } catch (e) {
      debugPrint('Error playing error sound: $e');
    }
  }

  Future<void> playWin() async {
    if (!isSoundEnabled) return;
    try {
      await _winPlayer.stop();
      await _winPlayer.play(AssetSource('audio/win.mp3'));
    } catch (e) {
      debugPrint('Error playing win sound: $e');
    }
  }

  void dispose() {
    try {
      _clickPlayer.dispose();
      _successPlayer.dispose();
      _errorPlayer.dispose();
      _winPlayer.dispose();
    } catch (e) {
      debugPrint('Error disposing audio players: $e');
    }
  }
}
