import 'dart:async';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../core/services/tts_service.dart';
import '../data/repeat_words_data.dart';
import '../domain/repeat_word.dart';

enum _Stage { intro, word, listening, completed }

enum _Answer { none, correct, wrong }

/// Repeat After Me, built to the sample section:
/// intro (cat in the park, "Repeat After Me", Let's Play), word screens
/// (animal card on the green hill, spelling pill, Say & Practice play
/// button, big TAP TO SAY mic), listening screen ("Hey ........!
/// I am listening") and the completed screen (stars, Next Word Adventure).
///
/// Flow the user set: tap play to hear the correct spelling first, then
/// the child says the word into the mic. A match turns the word
/// background light green; no match turns it light red.
class RepeatAfterMeScreen extends StatefulWidget {
  const RepeatAfterMeScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<RepeatAfterMeScreen> createState() => _RepeatAfterMeScreenState();
}

class _RepeatAfterMeScreenState extends State<RepeatAfterMeScreen> {
  static const _green = Color(0xFF12A83A);
  static const _darkGreen = Color(0xFF0B8A2A);
  static const _hill = Color(0xFF35B93F);
  static const _correctBg = Color(0xFFCDEFD2);
  static const _wrongBg = Color(0xFFFBD5D5);

  final SpeechToText _speech = SpeechToText();
  _Stage _stage = _Stage.intro;
  _Answer _answer = _Answer.none;
  int _index = 0;
  bool _speechReady = false;
  String _heard = '';

  /// Live microphone level, 0 = silent, 1 = very loud.
  double _soundLevel = 0;

  RepeatWord get _word => repeatAfterMeWords[_index];

  @override
  void dispose() {
    _speech.stop();
    super.dispose();
  }

  Future<void> _playSpelling() => widget.ttsService.speak(_word.spokenSpelling);

  Future<void> _startListening() async {
    setState(() {
      _stage = _Stage.listening;
      _answer = _Answer.none;
      _heard = '';
      _soundLevel = 0;
    });
    if (!_speechReady) {
      _speechReady = await _speech.initialize(
        onError: (_) => _finishListening(),
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            _finishListening();
          }
        },
      );
    }
    if (!mounted) return;
    if (!_speechReady) {
      // No mic / no permission: back to the word, say so plainly.
      setState(() => _stage = _Stage.word);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Microphone permission needed to listen.'),
        ),
      );
      return;
    }
    await _speech.listen(
      onResult: _onSpeechResult,
      // Dynamic voice level: quiet voice = small movement,
      // loud voice = big movement, silence = still.
      onSoundLevelChange: (level) {
        if (!mounted || _stage != _Stage.listening) return;
        // Platform level is roughly -2 (silent) to 10 (loud).
        final normalized = ((level + 2) / 12).clamp(0.0, 1.0);
        setState(() => _soundLevel = normalized);
      },
      listenOptions: SpeechListenOptions(
        localeId: 'en_US',
        listenFor: const Duration(seconds: 10),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        cancelOnError: false,
        autoPunctuation: false,
      ),
    );
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    if (result.recognizedWords.isNotEmpty) {
      _heard = result.recognizedWords;
    }
    // Do not wait for a final result that may never come:
    // as soon as a partial result matches the word, it is a success.
    if (_word.matchesSpeech(_heard)) {
      _finishListening();
    } else if (result.finalResult) {
      _finishListening();
    }
  }

  bool _finishing = false;

  Future<void> _finishListening() async {
    if (_finishing || _stage != _Stage.listening) return;
    _finishing = true;
    await _speech.stop();
    if (!mounted) return;
    final matched = _heard.isNotEmpty && _word.matchesSpeech(_heard);
    setState(() {
      _stage = _Stage.word;
      _answer = matched ? _Answer.correct : _Answer.wrong;
      _soundLevel = 0;
    });
    _finishing = false;
    if (matched) {
      await widget.ttsService.speak('Great job! ${_word.titleName}!');
      await Future<void>.delayed(const Duration(milliseconds: 1400));
      if (!mounted) return;
      setState(() => _stage = _Stage.completed);
      // Correct word: move on to the next word by itself.
      await Future<void>.delayed(const Duration(milliseconds: 2200));
      if (mounted && _stage == _Stage.completed) _nextWord();
    } else {
      await widget.ttsService.speak('Oops! Try again. Say ${_word.titleName}!');
    }
  }

  void _nextWord() {
    setState(() {
      _index = (_index + 1) % repeatAfterMeWords.length;
      _answer = _Answer.none;
      _stage = _Stage.word;
    });
  }

  void _playAgain() {
    setState(() {
      _answer = _Answer.none;
      _stage = _Stage.word;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      body: switch (_stage) {
        _Stage.intro => _intro(width, height),
        _Stage.word => _wordScreen(width, height),
        _Stage.listening => _listening(width, height),
        _Stage.completed => _completed(width, height),
      },
    );
  }

  // ---------- shared pieces ----------

  Widget _backButton() {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(side: BorderSide(color: _green, width: 2)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => Navigator.of(context).maybePop(),
        child: const SizedBox(
          width: 46,
          height: 46,
          child: Icon(Icons.arrow_back, color: Color(0xFF102027), size: 24),
        ),
      ),
    );
  }

  /// Sky, clouds and the big green hill from the sample word screens.
  Widget _hillBackground(double width, double height) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF7EC8F7), Color(0xFFCDEFFB), Color(0xFFEAF9EE)],
            ),
          ),
        ),
        Positioned(
          top: height * 0.03,
          left: -width * 0.08,
          child: _cloud(width * 0.42),
        ),
        Positioned(
          top: height * 0.09,
          right: -width * 0.1,
          child: _cloud(width * 0.52),
        ),
        Positioned(
          left: -width * 0.35,
          right: -width * 0.35,
          top: height * 0.475,
          bottom: -height * 0.25,
          child: Container(
            decoration: const BoxDecoration(
              color: _hill,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: width * 0.035,
          top: height * 0.295,
          child: Image.asset(
            'assets/images/repeat_house.png',
            width: width * 0.165,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _hillDecor(double width, double height) {
    Widget img(String asset, double w) => Image.asset(
      asset,
      width: w,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    return Stack(
      children: [
        Positioned(
          right: width * 0.06,
          top: height * 0.595,
          child: img('assets/images/repeat_sheep.png', width * 0.13),
        ),
        Positioned(
          left: -width * 0.035,
          top: height * 0.505,
          child: img('assets/images/repeat_sheep_black.png', width * 0.11),
        ),
        Positioned(
          left: width * 0.07,
          bottom: height * 0.075,
          child: img('assets/images/repeat_flower.png', width * 0.055),
        ),
        Positioned(
          right: width * 0.08,
          bottom: height * 0.09,
          child: img('assets/images/repeat_flower.png', width * 0.055),
        ),
        Positioned(
          left: width * 0.2,
          bottom: height * 0.018,
          child: img('assets/images/repeat_flower.png', width * 0.045),
        ),
      ],
    );
  }

  Widget _cloud(double w) {
    return Container(
      width: w,
      height: w * 0.42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(w),
      ),
    );
  }

  Widget _animalCard(double width, {double tilt = 0, double? maxSize}) {
    final bg = switch (_answer) {
      _Answer.correct => _correctBg,
      _Answer.wrong => _wrongBg,
      _Answer.none => Colors.white,
    };
    return Transform.rotate(
      angle: tilt,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        width: maxSize ?? (width * 0.52).clamp(180.0, 240.0),
        height: maxSize ?? (width * 0.52).clamp(180.0, 240.0),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: _darkGreen.withValues(alpha: 0.25),
              offset: const Offset(0, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Image.asset(
          _word.imageAsset,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => Image.asset(
            'assets/images/find_${_word.word.toLowerCase()}.png',
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.pets, size: 90, color: _green),
          ),
        ),
      ),
    );
  }

  Widget _micButton(double width, {required VoidCallback onTap}) {
    final d = (width * 0.34).clamp(118.0, 150.0);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: d,
        height: d,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFB9E7BC).withValues(alpha: 0.55),
        ),
        child: Container(
          margin: const EdgeInsets.all(13),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFD8F3DA),
          ),
          child: Container(
            margin: const EdgeInsets.all(11),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: _green,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.mic, color: Colors.white, size: 38),
                const SizedBox(height: 4),
                Text(
                  'TAP TO SAY',
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    color: Colors.white,
                    fontSize: (width * 0.032).clamp(11.0, 14.0),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Listening mic whose rings grow with the voice level:
  /// silent = still, quiet voice = small, loud voice = big.
  Widget _listeningMic(double width) {
    final scale = 1 + _soundLevel * 0.22;
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 120),
      child: _micButton(width, onTap: _finishListening),
    );
  }

  /// Voice bars that rise and fall with the live sound level.
  Widget _voiceBars(double width) {
    const phases = [0.45, 0.8, 1.0, 0.8, 0.45];
    return SizedBox(
      height: 54,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (final phase in phases)
            AnimatedContainer(
              duration: const Duration(milliseconds: 110),
              width: 9,
              height: 8 + _soundLevel * 44 * phase,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: _soundLevel > 0.04
                    ? _green
                    : _green.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
        ],
      ),
    );
  }

  // ---------- intro ----------

  Widget _intro(double width, double height) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/repeat_intro_bg.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _hillBackground(width, height),
          ),
        ),
        Positioned(
          left: width * 0.02,
          bottom: height * 0.185,
          child: Image.asset(
            'assets/images/repeat_intro_cat.png',
            width: width * 0.52,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              children: [
                Align(alignment: Alignment.centerLeft, child: _backButton()),
                SizedBox(height: height * 0.115),
                Align(
                  alignment: Alignment.centerRight,
                  child: _bubble('Repeat\nAfter Me', width),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: SizedBox(
                    width: double.infinity,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF3ED65F), Color(0xFF12B03E)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: _darkGreen.withValues(alpha: 0.45),
                            offset: const Offset(0, 5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: FilledButton(
                        onPressed: () => setState(() => _stage = _Stage.word),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(
                            vertical: height * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          "Let's Play",
                          style: TextStyle(
                            fontFamily: 'Fredoka',
                            fontSize: (width * 0.05).clamp(17.0, 22.0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.03),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _bubble(String text, double width) {
    return CustomPaint(
      painter: _CloudBubblePainter(),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.1,
          vertical: width * 0.085,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Fredoka',
            color: _darkGreen,
            fontSize: (width * 0.062).clamp(21.0, 28.0),
            fontWeight: FontWeight.w700,
            height: 1.15,
          ),
        ),
      ),
    );
  }

  // ---------- word ----------

  Widget _wordScreen(double width, double height) {
    final pillBg = switch (_answer) {
      _Answer.correct => _correctBg,
      _Answer.wrong => _wrongBg,
      _Answer.none => Colors.white,
    };
    return Stack(
      children: [
        Positioned.fill(child: _hillBackground(width, height)),
        Positioned.fill(child: _hillDecor(width, height)),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              children: [
                Row(
                  children: [
                    _backButton(),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star,
                            size: 15,
                            color: Color(0xFFFFB300),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'WORD ${_index + 1} OF ${repeatAfterMeWords.length}',
                            style: TextStyle(
                              fontFamily: 'Fredoka',
                              fontSize: (width * 0.034).clamp(12.0, 15.0),
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF0B6E4F),
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 46),
                  ],
                ),
                SizedBox(height: height * 0.055),
                _animalCard(
                  width,
                  maxSize: (height * 0.27).clamp(150.0, 240.0),
                ),
                SizedBox(height: height * 0.02),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.07,
                    vertical: height * 0.014,
                  ),
                  decoration: BoxDecoration(
                    color: pillBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${_word.dottedSpelling}  ·  ${_word.phonics}',
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      fontSize: (width * 0.052).clamp(18.0, 24.0),
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0B6E4F),
                    ),
                  ),
                ),
                if (_answer != _Answer.none) ...[
                  SizedBox(height: height * 0.012),
                  _answerBadge(width),
                ],
                SizedBox(height: height * 0.018),
                // Play first: hear the correct spelling.
                Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0E9F3E), Color(0xFF2FBF4F)],
                      ),
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: _darkGreen.withValues(alpha: 0.4),
                          offset: const Offset(0, 5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: _playSpelling,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                          vertical: height * 0.016,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.25),
                              ),
                              child: const Icon(
                                Icons.play_arrow,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            SizedBox(width: width * 0.03),
                            Text(
                              'Say & Practice ${_word.word}!',
                              style: TextStyle(
                                fontFamily: 'Fredoka',
                                color: Colors.white,
                                fontSize: (width * 0.048).clamp(16.0, 21.0),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: width * 0.03),
                            const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                _micButton(width, onTap: _startListening),
                SizedBox(height: height * 0.045),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Sign under the word: green check when correct,
  /// yellow/red cross when the word was not said correctly.
  Widget _answerBadge(double width) {
    final correct = _answer == _Answer.correct;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 7),
      decoration: BoxDecoration(
        color: correct ? const Color(0xFFDFF6E2) : const Color(0xFFFFF3C4),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: correct ? _green : const Color(0xFFF2B705),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            correct ? Icons.check_circle : Icons.cancel,
            size: 22,
            color: correct ? _green : const Color(0xFFE53935),
          ),
          const SizedBox(width: 7),
          Text(
            correct ? 'Great job! Correct!' : 'Try again!',
            style: TextStyle(
              fontFamily: 'Fredoka',
              fontSize: (width * 0.042).clamp(14.0, 18.0),
              fontWeight: FontWeight.w700,
              color: correct
                  ? const Color(0xFF0B6E4F)
                  : const Color(0xFFB26A00),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- listening ----------

  Widget _listening(double width, double height) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/repeat_listening_bg.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _hillBackground(width, height),
          ),
        ),
        Positioned(
          left: width * 0.08,
          bottom: height * 0.24,
          child: Image.asset(
            'assets/images/repeat_listening_cat.png',
            width: width * 0.56,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              children: [
                Align(alignment: Alignment.centerLeft, child: _backButton()),
                SizedBox(height: height * 0.05),
                _bubble('Hey ........ !\nI am listening', width),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    top: height * 0.035,
                    bottom: height * 0.05,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.elliptical(220, 90),
                    ),
                  ),
                  child: Column(
                    children: [
                      _listeningMic(width),
                      SizedBox(height: height * 0.015),
                      _voiceBars(width),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------- completed ----------

  Widget _completed(double width, double height) {
    return Stack(
      children: [
        Positioned.fill(child: _hillBackground(width, height)),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                Align(alignment: Alignment.centerLeft, child: _backButton()),
                SizedBox(height: height * 0.015),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                    vertical: height * 0.014,
                  ),
                  decoration: BoxDecoration(
                    color: _hill,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '🎉 Yay! Word Completed!',
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      color: Colors.white,
                      fontSize: (width * 0.05).clamp(17.0, 22.0),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.035),
                _animalCard(width, tilt: -0.09),
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _star(width * 0.15, -0.18),
                    _star(width * 0.19, 0),
                    _star(width * 0.15, 0.18),
                  ],
                ),
                SizedBox(height: height * 0.025),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                    vertical: height * 0.018,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    '"Hehehe! That was so much fun saying '
                    '${_word.word} together"',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      color: const Color(0xFF0B6E4F),
                      fontSize: (width * 0.044).clamp(15.0, 19.0),
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _nextWord,
                    style: FilledButton.styleFrom(
                      backgroundColor: _darkGreen,
                      padding: EdgeInsets.symmetric(vertical: height * 0.02),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: Text(
                      'Next Word Adventure  →',
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: (width * 0.048).clamp(16.0, 21.0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _playAgain,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF102027),
                      padding: EdgeInsets.symmetric(vertical: height * 0.02),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: Text(
                      'Play ${_word.word} Again  ↻',
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: (width * 0.048).clamp(16.0, 21.0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.035),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _star(double size, double tilt) {
    return Transform.rotate(
      angle: tilt,
      child: Container(
        width: size,
        height: size,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFC21C), Color(0xFFFF8A00)],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.star, color: Colors.white, size: size * 0.62),
      ),
    );
  }
}

/// White cloud thought bubble with a green outline, like the sample:
/// a ring of bumps around a rounded body, plus two small tail circles
/// pointing down-left toward the cat.
class _CloudBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Union of bumps + body so only the outer cloud outline is drawn.
    var body = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.1, h * 0.12, w * 0.8, h * 0.76),
          Radius.circular(w * 0.2),
        ),
      );
    final bumps = <(double, double, double)>[
      (0.18, 0.36, 0.15),
      (0.36, 0.18, 0.16),
      (0.6, 0.14, 0.17),
      (0.8, 0.22, 0.15),
      (0.89, 0.44, 0.14),
      (0.84, 0.68, 0.14),
      (0.64, 0.84, 0.15),
      (0.4, 0.86, 0.15),
      (0.19, 0.72, 0.14),
      (0.12, 0.54, 0.13),
    ];
    for (final (x, y, r) in bumps) {
      final bump = Path()
        ..addOval(Rect.fromCircle(center: Offset(w * x, h * y), radius: w * r));
      body = Path.combine(PathOperation.union, body, bump);
    }
    canvas.drawPath(body, Paint()..color = Colors.white);
    canvas.drawPath(
      body,
      Paint()
        ..color = const Color(0xFF0B8A2A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.4,
    );
    // Tail circles toward the cat's hand.
    for (final (x, y, r) in [(0.16, 1.04, 0.042), (0.07, 1.14, 0.026)]) {
      final circle = Path()
        ..addOval(Rect.fromCircle(center: Offset(w * x, h * y), radius: w * r));
      canvas.drawPath(circle, Paint()..color = Colors.white);
      canvas.drawPath(
        circle,
        Paint()
          ..color = const Color(0xFF0B8A2A)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
