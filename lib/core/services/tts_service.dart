import 'package:flutter_tts/flutter_tts.dart';

/// Text-to-speech wrapper used for the "Tap to hear" voice prompts.
class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> init() async {
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.1);
      _ready = true;
    } catch (_) {
      _ready = false;
    }
  }

  /// Speaks and waits until the voice finishes (with a safety timeout),
  /// so the screen can stay until the sentence is fully heard.
  Future<void> speakAndWait(String text) async {
    if (!_ready) await init();
    try {
      await _tts.awaitSpeakCompletion(true);
      await _tts.stop();
      await _tts.speak(text).timeout(const Duration(seconds: 12));
    } catch (_) {
      // Voice is best-effort; never block the game forever.
    } finally {
      try {
        await _tts.awaitSpeakCompletion(false);
      } catch (_) {}
    }
  }

  Future<void> speak(String text) async {
    if (!_ready) await init();
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      // Voice is best-effort; the game must keep working without it.
    }
  }
}
