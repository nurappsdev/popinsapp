import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../data/find_rounds_data.dart';
import '../domain/find_round.dart';

/// Find the Friend, built to the sample screens:
/// back button, step pill and star points on top, yellow speaker circle
/// with "LISTEN & FIND / Find the Dog!", green voice bar, big green word,
/// two picture cards, and the green "Say & Spell DOG!" button below.
class FindTheFriendScreen extends StatefulWidget {
  const FindTheFriendScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<FindTheFriendScreen> createState() => _FindTheFriendScreenState();
}

class _FindTheFriendScreenState extends State<FindTheFriendScreen> {
  static const _green = Color(0xFF12A83A);
  static const _darkGreen = Color(0xFF0B8A2A);

  int _index = 0;
  int _points = 140;
  FindOption? _picked;
  bool _locked = false;

  FindRound get _round => findTheFriendRounds[_index];
  bool get _isLast => _index == findTheFriendRounds.length - 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _speakFind());
  }

  void _speakFind() => widget.ttsService.speak('Find the ${_round.titleName}!');

  void _speakWord() => widget.ttsService.speak('${_round.titleName}!');

  void _speakSpell() =>
      widget.ttsService.speak('${_round.spelling}. ${_round.titleName}!');

  Future<void> _onPick(FindOption option) async {
    if (_locked) return;
    setState(() => _picked = option);

    if (!_round.isCorrect(option)) {
      await widget.ttsService.speak(
        'Oops! Try again! Find the ${_round.titleName}!',
      );
      return;
    }

    _locked = true;
    setState(() => _points += 10);
    await widget.ttsService.speak('${_round.titleName}! Great job!');
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;

    if (_isLast) {
      await _showCompletion();
    } else {
      setState(() {
        _index++;
        _picked = null;
        _locked = false;
      });
      _speakFind();
    }
  }

  Future<void> _showCompletion() async {
    await widget.ttsService.speak('Well done! You found all the friends!');
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('🎉 Well Done!', textAlign: TextAlign.center),
        content: Text(
          'You found all the friends!\n⭐ $_points points',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _index = 0;
                _points = 140;
                _picked = null;
                _locked = false;
              });
              _speakFind();
            },
            child: const Text(
              'Play Again',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _FindBackground())),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                width * 0.045,
                height * 0.012,
                width * 0.045,
                height * 0.026,
              ),
              child: Column(
                children: [
                  _topBar(context),
                  SizedBox(height: height * 0.03),
                  _listenHeader(),
                  SizedBox(height: height * 0.02),
                  _voiceBar(),
                  const Spacer(),
                  _bigWord(width),
                  SizedBox(height: height * 0.03),
                  Row(
                    children: [
                      _optionCard(_round.left, height),
                      SizedBox(width: width * 0.045),
                      _optionCard(_round.right, height),
                    ],
                  ),
                  const Spacer(),
                  _saySpellButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(
      children: [
        // Back button: white circle, green ring, like the sample.
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _green, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: _green.withValues(alpha: 0.35),
                offset: const Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, size: 26, color: Colors.black),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        const Spacer(),
        // Middle step pill: blue avatar + step checks that fill green
        // as each step is finished.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: _green, width: 2),
            boxShadow: [
              BoxShadow(
                color: _green.withValues(alpha: 0.35),
                offset: const Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Color(0xFF29B6F6),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('😊', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(width: 8),
              for (var i = 0; i < 2; i++) ...[
                _stepCheck(done: _index > i),
                if (i == 0) const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const Spacer(),
        // Star points.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: _green.withValues(alpha: 0.35),
                offset: const Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, color: Color(0xFFFFB300), size: 22),
              const SizedBox(width: 5),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Text(
                  '$_points',
                  key: ValueKey(_points),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF263238),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stepCheck({required bool done}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: done ? _green : const Color(0xFFE3F4E5),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check,
        size: 18,
        color: done ? Colors.white : const Color(0xFF9CCC9C),
      ),
    );
  }

  Widget _listenHeader() {
    return Row(
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: const Color(0xFFFFC21C),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.campaign, size: 40, color: Color(0xFF5D4037)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'LISTEN & FIND •',
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  color: Color(0xFFC62828),
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontFamily: 'Fredoka',
                    color: Color(0xFF102027),
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                  ),
                  children: [
                    const TextSpan(text: 'Find the '),
                    TextSpan(
                      text: _round.titleName,
                      style: const TextStyle(
                        color: Color(0xFF8E24AA),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFFFFC21C),
                        decorationThickness: 4,
                      ),
                    ),
                    const TextSpan(text: '!'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _voiceBar() {
    return GestureDetector(
      onTap: _speakWord,
      child: Container(
        height: 68,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: _green,
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: _darkGreen.withValues(alpha: 0.55),
              offset: const Offset(0, 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.volume_up, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 14),
            Text(
              '"${_round.word}!"',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final h in [12.0, 20.0, 28.0, 20.0, 12.0]) ...[
                    Container(
                      width: 5,
                      height: h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 5),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigWord(double width) {
    // Sample style by code: chunky rounded Fredoka text, green fill,
    // soft green glow around the letters. No word image needed.
    final fontSize = (width * 0.21).clamp(62.0, 92.0);
    TextStyle wordStyle(Color color, List<Shadow> shadows) => TextStyle(
      fontFamily: 'Fredoka',
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1,
      letterSpacing: 1,
      color: color,
      shadows: shadows,
    );
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: animation,
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: Stack(
        key: ValueKey(_round.word),
        alignment: Alignment.center,
        children: [
          // Glow layer behind the letters, like the sample.
          Text(
            _round.word,
            style: wordStyle(_green, [
              Shadow(
                color: _green.withValues(alpha: 0.65),
                offset: Offset.zero,
                blurRadius: 22,
              ),
              Shadow(
                color: const Color(0xFF9BE15D).withValues(alpha: 0.8),
                offset: const Offset(0, 4),
                blurRadius: 16,
              ),
            ]),
          ),
          Text(
            _round.word,
            style: wordStyle(_green, [
              Shadow(
                color: _darkGreen.withValues(alpha: 0.35),
                offset: const Offset(0, 3),
                blurRadius: 2,
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _optionCard(FindOption option, double height) {
    final isPicked = _picked == option;
    final correct = _round.isCorrect(option);
    final borderColor = !isPicked
        ? _green
        : correct
        ? _darkGreen
        : Colors.redAccent;

    return Expanded(
      child: GestureDetector(
        onTap: () => _onPick(option),
        child: AnimatedScale(
          scale: isPicked && correct ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.elasticOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: (height * 0.185).clamp(132.0, 190.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: borderColor, width: 3.5),
              boxShadow: [
                BoxShadow(
                  color: _green.withValues(alpha: 0.55),
                  offset: const Offset(0, 6),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Image.asset(
                      option.imageAsset,
                      height: (height * 0.185).clamp(132.0, 190.0) - 40,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Text(
                        option.emoji,
                        style: const TextStyle(fontSize: 92),
                      ),
                    ),
                  ),
                ),
                if (isPicked)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(
                      correct ? Icons.check_circle : Icons.cancel,
                      color: correct ? _green : Colors.redAccent,
                      size: 32,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _saySpellButton() {
    return GestureDetector(
      onTap: _speakSpell,
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: _green,
          borderRadius: BorderRadius.circular(36),
          boxShadow: [
            BoxShadow(
              color: _darkGreen.withValues(alpha: 0.55),
              offset: const Offset(0, 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Flexible(
              child: Text(
                'Say & Spell ${_round.word}!',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Fredoka',
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, color: Colors.white, size: 26),
          ],
        ),
      ),
    );
  }
}

/// Sample background: pale blue sky with soft blurred pastel blobs.
class _FindBackground extends CustomPainter {
  const _FindBackground();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFAEE6FF), Color(0xFFE3F7FF), Color(0xFFF4FBEA)],
          stops: [0, 0.5, 1],
        ).createShader(rect),
    );

    void blob(Offset center, double radius, Color color) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = color.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40),
      );
    }

    blob(
      Offset(size.width * 0.25, size.height * 0.18),
      90,
      const Color(0xFFFFCC80),
    );
    blob(
      Offset(size.width * 0.85, size.height * 0.30),
      80,
      const Color(0xFFA5D6A7),
    );
    blob(
      Offset(size.width * 0.55, size.height * 0.55),
      110,
      const Color(0xFFFFAB91),
    );
    blob(
      Offset(size.width * 0.15, size.height * 0.78),
      90,
      const Color(0xFFC5E1A5),
    );
    blob(
      Offset(size.width * 0.90, size.height * 0.85),
      100,
      const Color(0xFFFFE082),
    );
    // A few tiny sparkles like the sample sky.
    for (final p in [
      Offset(size.width * 0.12, size.height * 0.12),
      Offset(size.width * 0.88, size.height * 0.14),
      Offset(size.width * 0.70, size.height * 0.42),
    ]) {
      canvas.drawCircle(
        p,
        3,
        Paint()..color = Colors.white.withValues(alpha: 0.8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
