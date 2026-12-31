import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';

/// Word Bubble Pop: pop the big center bubble for the word.
/// 10 words like the Figma section, then a completed screen.
class WordBubblePopScreen extends StatefulWidget {
  const WordBubblePopScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  static const words = [
    'CAT',
    'DOG',
    'RAT',
    'SUN',
    'COW',
    'FOX',
    'OWL',
    'BEE',
    'HEN',
    'ANT',
  ];

  @override
  State<WordBubblePopScreen> createState() => _WordBubblePopScreenState();
}

class _WordBubblePopScreenState extends State<WordBubblePopScreen> {
  int _index = 0;
  bool _popped = false;
  bool _completed = false;
  String? _wrong;

  String get _word => WordBubblePopScreen.words[_index];
  String get _asset => 'assets/images/find_${_word.toLowerCase()}.png';

  List<String> get _distractors {
    final all = WordBubblePopScreen.words;
    return [
      all[(_index + 3) % all.length],
      all[(_index + 5) % all.length],
      all[(_index + 7) % all.length],
      all[(_index + 8) % all.length],
    ];
  }

  void _say() {
    widget.ttsService.speak('${_word.split('').join('. ')}. $_word!');
  }

  void _tapCenter() {
    if (_popped) return;
    setState(() => _popped = true);
    widget.ttsService.speak('Yay! Pop! $_word!');
    Future<void>.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) setState(() => _completed = true);
    });
  }

  void _tapWrong(String word) {
    setState(() => _wrong = word);
    widget.ttsService.speak('Oops! That is $word. Pop the $_word!');
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _wrong = null);
    });
  }

  void _next() {
    setState(() {
      _index = (_index + 1) % WordBubblePopScreen.words.length;
      _popped = false;
      _completed = false;
      _wrong = null;
    });
    _say();
  }

  void _again() {
    setState(() {
      _popped = false;
      _completed = false;
    });
    _say();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      body: _completed ? _completedScreen(width, height) : _game(width, height),
    );
  }

  Widget _game(double width, double height) {
    final d = _distractors;
    // Correct bubble moves around: upore, nice, bame, dane, majhe.
    const slots = <(double, double)>[
      (0.08, 0.06),
      (0.60, 0.10),
      (0.10, 0.58),
      (0.62, 0.56),
      (0.27, 0.20),
    ];
    final correctSlot = (_index * 2 + 1) % slots.length;
    var di = 0;
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/images/bubble_bg.jpg', fit: BoxFit.cover),
        ),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Row(
                  children: [
                    _backButton(),
                    const Spacer(),
                    _starsPill(width),
                    const Spacer(),
                    SizedBox(width: width * 0.11),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    for (var slot = 0; slot < slots.length; slot++)
                      if (slot == correctSlot)
                        Positioned(
                          left: width * slots[slot].$1,
                          top: height * slots[slot].$2,
                          child: _popped
                              ? _popDots(width * 0.40)
                              : GestureDetector(
                                  onTap: _tapCenter,
                                  child: _bubble(width * 0.40, _asset),
                                ),
                        )
                      else
                        _bubbleAt(
                          width,
                          height,
                          d[di++],
                          slots[slot].$1,
                          slots[slot].$2,
                          0.40,
                        ),
                  ],
                ),
              ),
              _bottomCard(width, height),
              SizedBox(height: height * 0.025),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bubbleAt(
    double width,
    double height,
    String word,
    double x,
    double y,
    double scale,
  ) {
    return Positioned(
      left: width * x,
      top: height * y,
      child: GestureDetector(
        onTap: () => _tapWrong(word),
        child: _bubble(
          width * scale,
          'assets/images/find_${word.toLowerCase()}.png',
          wrong: _wrong == word,
        ),
      ),
    );
  }

  Widget _bubble(
    double d,
    String asset, {
    bool hero = false,
    bool wrong = false,
  }) {
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: wrong
            ? const Color(0xFFFFCDD2).withValues(alpha: 0.75)
            : Colors.white.withValues(alpha: 0.45),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.9),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: d * 0.68,
          height: d * 0.68,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              color: hero ? const Color(0xFF2EAB3B) : const Color(0xFFFFB25E),
              width: hero ? 3 : 2,
            ),
          ),
          padding: EdgeInsets.all(d * 0.09),
          child: Image.asset(asset, fit: BoxFit.contain),
        ),
      ),
    );
  }

  Widget _popDots(double d) {
    return SizedBox(
      width: d,
      height: d,
      child: Stack(
        children: [
          Center(
            child: Opacity(
              opacity: 0.35,
              child: Image.asset(_asset, width: d * 0.4),
            ),
          ),
          for (var i = 0; i < 12; i++)
            Positioned(
              left: d / 2 + math.cos(i * math.pi / 6) * d * 0.42 - d * 0.045,
              top: d / 2 + math.sin(i * math.pi / 6) * d * 0.42 - d * 0.045,
              child: Container(
                width: d * 0.09,
                height: d * 0.09,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF2EAB3B),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bottomCard(double width, double height) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.045),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.016,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.15,
            height: width * 0.15,
            decoration: BoxDecoration(
              color: const Color(0xFFFFC93C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.star, color: Color(0xFF7A4D00), size: 34),
          ),
          SizedBox(width: width * 0.035),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YAY! POP! 🎉',
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: (width * 0.034).clamp(12.0, 15.0),
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0B7A24),
                  ),
                ),
                Text(
                  '${_word.split('').join(' - ')} ! 🐾',
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: (width * 0.055).clamp(20.0, 26.0),
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _say,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.045,
                vertical: height * 0.016,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E9E2A).withValues(alpha: 0.45),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.volume_up, color: Colors.white, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    'Say ${_word[0]}${_word.substring(1).toLowerCase()}!',
                    style: const TextStyle(
                      fontFamily: 'Fredoka',
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _starsPill(double width) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 5; i++) ...[
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < 3
                    ? const Color(0xFFFFB300)
                    : i == 3
                    ? const Color(0xFF2EAB3B)
                    : const Color(0xFFE1D5F5),
              ),
              child: Icon(
                i < 3 ? Icons.star : Icons.circle,
                size: 14,
                color: Colors.white,
              ),
            ),
            if (i < 4) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }

  Widget _backButton() {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: const Color(0xFFB9E7BC), width: 2),
        ),
        child: const Icon(Icons.arrow_back, color: Colors.black87),
      ),
    );
  }

  Widget _completedScreen(double width, double height) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/images/bubble_bg.jpg', fit: BoxFit.cover),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                Align(alignment: Alignment.centerLeft, child: _backButton()),
                SizedBox(height: height * 0.02),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    '✓ Yay! Word Completed!',
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.03),
                Container(
                  width: width * 0.42,
                  height: width * 0.42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xFFB9E7BC),
                      width: 3,
                    ),
                  ),
                  padding: EdgeInsets.all(width * 0.06),
                  child: Image.asset(_asset, fit: BoxFit.contain),
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < 3; i++)
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFB300),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: height * 0.025),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    '"Hehehe! That was so much fun popping $_word together!"',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, height: 1.35),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _next,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      'Next Word Adventure →',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                GestureDetector(
                  onTap: _again,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      'Play $_word Again ↻',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Fredoka',
                        color: Color(0xFF0B7A24),
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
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
}
