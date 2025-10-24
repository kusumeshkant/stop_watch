import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/ticker.dart';

class StopwatchController extends GetxController {
  final RxBool isRunning = false.obs;
  final RxString elapsedTime = '00:00:00'.obs;
  final RxList<String> laps = <String>[].obs;

  late Stopwatch _stopwatch;
  late final Ticker _ticker;

  @override
  void onInit() {
    super.onInit();
    _stopwatch = Stopwatch();
    _ticker = Ticker(_onTick);
  }

  void _onTick(Duration _) {
    if (_stopwatch.isRunning) {
      final elapsed = _stopwatch.elapsed;
      final minutes = (elapsed.inMinutes % 60).toString().padLeft(2, '0');
      final seconds = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
      final milliseconds = ((elapsed.inMilliseconds % 1000) ~/ 10)
          .toString()
          .padLeft(2, '0');
      elapsedTime.value = "$minutes:$seconds:$milliseconds";
    }
  }

  void startStop() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
      _ticker.stop();
      isRunning.value = false;
    } else {
      _stopwatch.start();
      _ticker.start();
      isRunning.value = true;
    }
  }

  void reset() {
    _stopwatch.reset();
    _ticker.stop();
    isRunning.value = false;
    elapsedTime.value = '00:00:00';
    laps.clear();
  }

  void addLap() {
    final recentElapsed = elapsedTime.value;

    if (laps.contains(recentElapsed)) {
      Get.snackbar(
        'Duplicate Lap',
        'This lap time already exists.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent.withValues(alpha: 0.8),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    laps.insert(0, elapsedTime.value);
  }

  @override
  void onClose() {
    _ticker.dispose();
    super.onClose();
  }
}
