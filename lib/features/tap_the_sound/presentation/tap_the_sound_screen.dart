import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../find_the_friend/presentation/find_the_friend_screen.dart';
import '../data/letter_data.dart';
import '../domain/letter_item.dart';
import 'widgets/glossy_letter.dart';
import 'widgets/option_card.dart';
import 'widgets/sky_background.dart';

class TapTheSoundScreen extends StatefulWidget {
  const TapTheSoundScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<TapTheSoundScreen> createState() => _TapTheSoundScreenState();
}

class _TapTheSoundScreenState extends State<TapTheSoundScreen> {
  int _index = 0;
  int _stars = 0;
  LetterOption? _picked;

  /// Name labels stay hidden while guessing; they only reveal (both
  /// cards, with animation) after the correct picture is tapped.
  bool _revealed = false;
  bool _locked = false;

  LetterItem get _item => tapTheSoundLetters[_index];
  bool get _isLast => _index == tapTheSoundLetters.length - 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _speakQuestion());
  }

  void _speakQuestion() => widget.ttsService.speak(_item.question);

  OptionState _stateFor(LetterOption option) {
    if (_picked != option) return OptionState.idle;
    return _item.isCorrect(option) ? OptionState.correct : OptionState.wrong;
  }

  Future<void> _onPick(LetterOption option) async {
    if (_locked) return;
    setState(() => _picked = option);

    if (!_item.isCorrect(option)) {
      // Wrong tap: no name text is revealed, just say it is wrong.
      await widget.ttsService.speak('Oops! Try again! ${_item.question}');
      return;
    }

    _locked = true;
    setState(() {
      _stars++;
      _revealed = true;
    });
    await widget.ttsService.speak('${option.name}! Great job!');
    // Give the child time to see both name labels pop in.
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;

    if (_isLast) {
      await _showCompletion();
    } else {
      setState(() {
        _index++;
        _picked = null;
        _revealed = false;
        _locked = false;
      });
      _speakQuestion();
    }
  }

  Future<void> _showCompletion() async {
    await widget.ttsService.speak('Well done! You finished A to J!');
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('🎉 Well Done!', textAlign: TextAlign.center),
        content: Text(
          'You finished A to J!\n⭐ $_stars stars',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF2933B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(this.context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) =>
                      FindTheFriendScreen(ttsService: widget.ttsService),
                ),
              );
            },
            child: const Text(
              'Find the Friend →',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _index = 0;
                _stars = 0;
                _picked = null;
                _revealed = false;
                _locked = false;
              });
              _speakQuestion();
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
          const SkyBackground(),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    width * 0.04,
                    height * 0.014,
                    width * 0.04,
                    0,
                  ),
                  child: Row(
                    children: [
                      // Back button
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: Colors.black87,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Progress bar with avatar and star badge
                      Expanded(
                        child: Container(
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(19),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4FC3F7),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Text(
                                    '🐱',
                                    style: TextStyle(fontSize: 14),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: LinearProgressIndicator(
                                    value:
                                        (_index + 1) /
                                        tapTheSoundLetters.length,
                                    minHeight: 12,
                                    color: AppColors.green,
                                    backgroundColor: const Color(0xFFE8F5E9),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('⭐✓', style: TextStyle(fontSize: 14)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Diamonds
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: const [
                            Text('💎', style: TextStyle(fontSize: 15)),
                            SizedBox(width: 4),
                            Text(
                              '120',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Sound icon
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.volume_up,
                            size: 20,
                            color: AppColors.green,
                          ),
                          onPressed: _speakQuestion,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),

                GlossyLetter(letter: _item.letter, color: _item.color),

                SizedBox(height: height * 0.018),

                // TAP TO HEAR — original Figma exported button asset
                GestureDetector(
                  onTap: _speakQuestion,
                  child: Image.asset(
                    'assets/images/tap_to_hear_button.png',
                    width: (width * 0.8).clamp(260.0, 360.0),
                    fit: BoxFit.contain,
                  ),
                ),

                const Spacer(flex: 1),

                // Option Cards
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Row(
                    children: [
                      OptionCard(
                        option: _item.left,
                        state: _stateFor(_item.left),
                        onTap: () => _onPick(_item.left),
                        highlightColor: _item.color,
                        showLabel: _revealed,
                        showBigName: _revealed && _item.isCorrect(_item.left),
                      ),
                      SizedBox(width: width * 0.04),
                      OptionCard(
                        option: _item.right,
                        state: _stateFor(_item.right),
                        onTap: () => _onPick(_item.right),
                        highlightColor: _item.color,
                        showLabel: _revealed,
                        showBigName: _revealed && _item.isCorrect(_item.right),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),

                // Bottom speech bubble + blue mascot on green wave
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    width * 0.04,
                    0,
                    width * 0.03,
                    height * 0.03,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.12),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    color: Color(0xFF263238),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    height: 1.25,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text:
                                          'Can you tap the one that starts with "',
                                    ),
                                    TextSpan(
                                      text:
                                          '${_item.letter.toUpperCase()}${_item.letter.toLowerCase()}',
                                      style: const TextStyle(
                                        color: Color(0xFFF4511E),
                                        fontWeight: FontWeight.w900,
                                        fontSize: 16,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xFFF4511E),
                                        decorationThickness: 2,
                                      ),
                                    ),
                                    const TextSpan(text: '"?'),
                                  ],
                                ),
                              ),
                            ),
                            // speech bubble tail pointing to mascot
                            Positioned(
                              right: -7,
                              top: 22,
                              child: Transform.rotate(
                                angle: 0.785,
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Image.asset(
                        'assets/images/mascot_blue.png',
                        width: (width * 0.185).clamp(60.0, 88.0),
                        height: (width * 0.185).clamp(60.0, 88.0),
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
