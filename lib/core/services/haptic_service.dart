import 'package:vibration/vibration.dart';

/// Service for haptic feedback (vibration)
/// Provides vibration feedback for counter increments and alignment
class HapticService {
  static final HapticService _instance = HapticService._internal();

  factory HapticService() {
    return _instance;
  }

  HapticService._internal();

  /// Light vibration for counter increment
  Future<void> lightVibrate() async {
    await Vibration.vibrate(duration: 50);
  }

  /// Heavy vibration for important events
  Future<void> heavyVibrate() async {
    await Vibration.vibrate(duration: 100);
  }

  /// Pattern vibration for Qibla alignment
  Future<void> patternVibrate() async {
    await Vibration.vibrate(pattern: [0, 100, 200, 100]);
  }
}
