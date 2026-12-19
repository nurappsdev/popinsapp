import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_theme.dart';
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
      await widget.ttsService.speak('Try again! ${_item.question}');
      return;
    }

    _locked = true;
    setState(() => _stars++);
    await widget.ttsService.speak('Great job! ${option.name}!');
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;

    if (_isLast) {
      await _showCompletion();
    } else {
      setState(() {
        _index++;
        _picked = null;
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
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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

                const SizedBox(height: 16),

                // TAP TO HEAR Button
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF9800),
                        Color(0xFF7CB342),
                        Color(0xFF43A047),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withValues(alpha: 0.45),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: _speakQuestion,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 12,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.volume_up,
                                color: AppColors.green,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'TAP TO HEAR',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 1),

                // Option Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      OptionCard(
                        option: _item.left,
                        state: _stateFor(_item.left),
                        onTap: () => _onPick(_item.left),
                        highlightColor: _item.color,
                      ),
                      const SizedBox(width: 16),
                      OptionCard(
                        option: _item.right,
                        state: _stateFor(_item.right),
                        onTap: () => _onPick(_item.right),
                        highlightColor: _item.color,
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),

                // Bottom Hint & Mascot Footer
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    ),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerRight,
                    children: [
                      // Speech bubble box
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.fromLTRB(16, 12, 80, 20),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: const TextStyle(
                              color: Color(0xFF333333),
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                            children: [
                              const TextSpan(
                                text: 'Can you tap the one that starts with "',
                              ),
                              TextSpan(
                                text:
                                    '${_item.letter.toUpperCase()}${_item.letter.toLowerCase()}',
                                style: TextStyle(
                                  color: _item.color,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                ),
                              ),
                              const TextSpan(text: '"?'),
                            ],
                          ),
                        ),
                      ),
                      // Cute mascot on the right
                      Positioned(
                        right: 16,
                        bottom: 10,
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: const Color(0xFF29B6F6),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Text('🐱', style: TextStyle(fontSize: 32)),
                              Positioned(
                                top: 2,
                                right: 2,
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: const BoxDecoration(
                                    color: Colors.amber,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '⭐',
                                      style: TextStyle(fontSize: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
