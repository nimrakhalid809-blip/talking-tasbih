import 'package:flutter_tts/flutter_tts.dart';

/// Service for text-to-speech functionality
/// Handles voice announcements for all app features
class TtsService {
  static final TtsService _instance = TtsService._internal();
  late final FlutterTts _flutterTts;

  factory TtsService() {
    return _instance;
  }

  TtsService._internal() {
    _flutterTts = FlutterTts();
  }

  /// Initialize TTS with language settings
  Future<void> initialize(String language) async {
    await _flutterTts.setLanguage(language);
    await _flutterTts.setSpeechRate(0.5);
  }

  /// Speak text using TTS
  Future<void> speak(String text) async {
    await _flutterTts.speak(text);
  }

  /// Stop current speech
  Future<void> stop() async {
    await _flutterTts.stop();
  }
}
