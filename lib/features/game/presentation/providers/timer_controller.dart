import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class TimerController extends StateNotifier<int> {
  Timer? _timer;
  final Ref ref;
  
  TimerController(this.ref) : super(0) {
    ref.onDispose(() {
      _timer?.cancel();
    });
  }

  void start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      state++;
    });
  }

  void pause() {
    _timer?.cancel();
  }

  void resume() {
    if (_timer?.isActive != true) {
      start();
    }
  }

  void reset() {
    _timer?.cancel();
    state = 0;
  }

  String getFormattedTime() {
    final hours = state ~/ 3600;
    final minutes = (state % 3600) ~/ 60;
    final seconds = state % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

final timerControllerProvider = StateNotifierProvider<TimerController, int>((ref) {
  return TimerController(ref);
});
