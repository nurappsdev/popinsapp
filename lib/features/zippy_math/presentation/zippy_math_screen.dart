import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';

class MathQuestion {
  const MathQuestion(this.terms, this.op, this.options);
  final List<int> terms;
  final String op;
  final List<int> options;
  int get answer =>
      op == '-' ? terms.first - terms.last : terms.fold(0, (a, b) => a + b);
  String get spoken =>
      '${terms.join(op == '-' ? ' minus ' : ' plus ')} equals what?';
}

const zippyLevels = <List<MathQuestion>>[
  [
    MathQuestion([1, 1], '+', [3, 2]),
    MathQuestion([2, 1], '+', [4, 3]),
    MathQuestion([2, 2], '+', [3, 4]),
    MathQuestion([3, 1], '+', [2, 4]),
    MathQuestion([3, 2], '+', [4, 5]),
  ],
  [
    MathQuestion([4, 3], '+', [6, 7]),
    MathQuestion([5, 2], '+', [7, 8]),
    MathQuestion([6, 3], '+', [7, 9]),
    MathQuestion([5, 5], '+', [10, 8]),
    MathQuestion([7, 2], '+', [6, 9]),
  ],
  [
    MathQuestion([9, 4], '-', [5, 7]),
    MathQuestion([8, 2], '+', [10, 8]),
    MathQuestion([7, 3], '-', [5, 4]),
    MathQuestion([6, 4], '+', [8, 10]),
    MathQuestion([10, 6], '-', [5, 4]),
  ],
  [
    MathQuestion([12, 5], '+', [15, 17]),
    MathQuestion([17, 8], '-', [10, 9]),
    MathQuestion([14, 3], '+', [15, 17]),
    MathQuestion([20, 7], '-', [11, 13]),
    MathQuestion([11, 8], '+', [19, 17]),
  ],
  // Figma Level 5 has only 2 screens and both options were wrong
  // (15/17 for answers 8 and 30), so correct option included.
  [
    MathQuestion([2, 2, 2, 2], '+', [6, 8]),
    MathQuestion([5, 5, 5, 5, 5, 5], '+', [30, 25]),
  ],
  [
    MathQuestion([2, 2, 2], '+', [7, 6]),
    MathQuestion([3, 3, 3], '+', [7, 9]),
    MathQuestion([5, 5, 5], '+', [15, 12]),
    MathQuestion([10, 10, 10], '+', [30, 20]),
    MathQuestion([4, 4, 4, 4, 4], '+', [24, 20]),
  ],
];

const _levelMeta = [
  ('🏅', 'Count and add 🎉', 'COMPLETED', Color(0xFFDFF5D8)),
  ('🌈', 'Add within 10', '+30 XP', Color(0xFFE3F0FF)),
  ('🚀', 'Add and take away within 10', '+50 XP', Color(0xFFFFE9E2)),
  ('💖', 'Add and take away within 20', '+40 XP', Color(0xFFFFE3EF)),
  ('✨', 'Equal groups of 2s, 5s and 10s', '+40 XP', Color(0xFFFFF6D8)),
  ('📖', 'Multiply by repeated addition', '+40 XP', Color(0xFFFFF3D6)),
];

class ZippyMathScreen extends StatelessWidget {
  const ZippyMathScreen({super.key, required this.ttsService});
  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              SizedBox(height: height * 0.012),
              Row(
                children: [
                  _BackButton(onTap: () => Navigator.pop(context)),
                  Expanded(
                    child: Text(
                      'Zippy Math',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: (width * 0.055).clamp(20.0, 26.0),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.12),
                ],
              ),
              Image.asset(
                'assets/images/onboard_robot.png',
                height: (height * 0.14).clamp(95.0, 135.0),
                fit: BoxFit.contain,
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(width * 0.04),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4FBF2),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFDCEBDA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: const Color(0xFF35C759),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.home,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      '7-Day Super Streak!',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'Fredoka',
                                        fontSize: (width * 0.045).clamp(
                                          16.0,
                                          20.0,
                                        ),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDFF5D8),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'MAX',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF1E9E2A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                "Learn Through Math's, Grow Through Math's.",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF666666),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDFF5D8),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '🎁 Streak Chest Ready!',
                                  style: TextStyle(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  'Where Young Minds Became Storytellers.',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF555555),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.lock_open, size: 16),
                            label: const Text('Open'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF22B33A),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  const Icon(
                    Icons.track_changes,
                    color: Color(0xFF1E9E2A),
                    size: 20,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Game Level',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: (width * 0.05).clamp(18.0, 23.0),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDFF5D8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '1 of 6 Done ⭐',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E7A28),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < 6; i++) ...[
                _LevelCard(
                  index: i,
                  onPlay: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ZippyMathPuzzleScreen(
                        level: i + 1,
                        questions: zippyLevels[i],
                        ttsService: ttsService,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.index, required this.onPlay});
  final int index;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final meta = _levelMeta[index];
    final first = index == 0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: first ? const Color(0xFFF0FAEC) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: first ? const Color(0xFF35C759) : const Color(0xFFE4EFE2),
          width: first ? 1.6 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: (width * 0.15).clamp(52.0, 64.0),
            height: (width * 0.15).clamp(52.0, 64.0),
            decoration: BoxDecoration(
              color: meta.$4,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(meta.$1, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Level -${index + 1}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Fredoka',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: first
                            ? const Color(0xFF22B33A)
                            : const Color(0xFFE8F4FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        meta.$3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: first ? Colors.white : const Color(0xFF2B7CD3),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  meta.$2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: first ? 1 : 0.35,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE7EFE5),
                    valueColor: AlwaysStoppedAnimation(
                      first ? const Color(0xFF22B33A) : const Color(0xFF7FB2E5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton.icon(
            onPressed: onPlay,
            icon: Icon(
              first ? Icons.card_giftcard : Icons.play_arrow,
              size: 16,
            ),
            label: Text(first ? 'Claim' : 'Play'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF22B33A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF35C759), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Icon(Icons.arrow_back, color: Color(0xFF333333)),
      ),
    );
  }
}

class ZippyMathPuzzleScreen extends StatefulWidget {
  const ZippyMathPuzzleScreen({
    super.key,
    required this.level,
    required this.questions,
    required this.ttsService,
  });
  final int level;
  final List<MathQuestion> questions;
  final TtsService ttsService;

  @override
  State<ZippyMathPuzzleScreen> createState() => _ZippyMathPuzzleState();
}

class _ZippyMathPuzzleState extends State<ZippyMathPuzzleScreen> {
  int _index = 0;
  int? _wrong;
  bool _solved = false;
  bool _busy = false;

  MathQuestion get _q => widget.questions[_index];

  Future<void> _tap(int value) async {
    if (_busy || _solved) return;
    if (value != _q.answer) {
      setState(() => _wrong = value);
      await widget.ttsService.speak('Wrong! Try again.');
      return;
    }
    setState(() {
      _solved = true;
      _busy = true;
      _wrong = null;
    });
    final last = _index == widget.questions.length - 1;
    await widget.ttsService.speakAndWait(
      last
          ? 'Correct! ${_q.spoken.replaceAll('what', '${_q.answer}')}. Well done! Level ${widget.level} complete!'
          : 'Correct! ${_q.spoken.replaceAll('what', '${_q.answer}')}',
    );
    if (!mounted) return;
    if (last) {
      Navigator.pop(context);
    } else {
      setState(() {
        _index++;
        _solved = false;
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final tile = (width * 0.185).clamp(58.0, 82.0);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF8EDCF5),
                  Color(0xFFB9EFD8),
                  Color(0xFF8FE388),
                ],
              ),
            ),
          ),
          Positioned(
            right: -width * 0.12,
            top: height * 0.11,
            child: _Cloud(width: width * 0.62),
          ),
          Positioned(
            left: -width * 0.08,
            top: height * 0.30,
            child: _Cloud(width: width * 0.55),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: height * 0.09,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF57C84B),
                borderRadius: BorderRadius.vertical(
                  top: Radius.elliptical(300, 40),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _BackButton(onTap: () => Navigator.pop(context)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                radius: 15,
                                backgroundColor: Color(0xFF35B6E8),
                                child: Text(
                                  '😊',
                                  style: TextStyle(fontSize: 15),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value:
                                        (_index + (_solved ? 1 : 0)) /
                                        widget.questions.length,
                                    minHeight: 14,
                                    backgroundColor: const Color(0xFFE2F3E0),
                                    valueColor: const AlwaysStoppedAnimation(
                                      Color(0xFF35C759),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text('⭐', style: TextStyle(fontSize: 14)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          '💎 120',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.13),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 10,
                    children: [
                      for (var i = 0; i < _q.terms.length; i++) ...[
                        if (i > 0) _OpChip(_q.op),
                        _NumTile(
                          '${_q.terms[i]}',
                          size: tile,
                          colors: i.isEven
                              ? const [Color(0xFF9B5DE5), Color(0xFF6A2FBF)]
                              : const [Color(0xFF2B6FE8), Color(0xFF173F9E)],
                        ),
                      ],
                      const _OpChip('='),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _NumTile(
                            _solved ? '${_q.answer}' : '?',
                            size: tile,
                            colors: _solved
                                ? const [Color(0xFF35C759), Color(0xFF1E9E2A)]
                                : const [Color(0xFFFFB25E), Color(0xFFF28A1D)],
                          ),
                          const Positioned(
                            right: -8,
                            bottom: -8,
                            child: Text('⭐', style: TextStyle(fontSize: 22)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.045),
                  if (_wrong != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE3E3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '❌ Wrong! Try again!',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Color(0xFFC62828),
                        ),
                      ),
                    )
                  else if (_solved)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDFF5D8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '✅ Correct!',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E7A28),
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 34),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < _q.options.length; i++) ...[
                        if (i > 0) const SizedBox(width: 16),
                        GestureDetector(
                          onTap: () => _tap(_q.options[i]),
                          child: _NumTile(
                            '${_q.options[i]}',
                            size: (width * 0.27).clamp(88.0, 118.0),
                            colors: _wrong == _q.options[i]
                                ? const [Color(0xFFFF8A80), Color(0xFFE53935)]
                                : i == 0
                                ? const [Color(0xFF29B6F6), Color(0xFF0288D1)]
                                : const [Color(0xFF3ECF8E), Color(0xFF15965C)],
                            underline: true,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => widget.ttsService.speak(_q.spoken),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF35C759), Color(0xFF159A2E)],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF159A2E,
                            ).withValues(alpha: 0.45),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Tap to hear !',
                                  style: TextStyle(
                                    fontFamily: 'Fredoka',
                                    fontSize: (width * 0.055).clamp(20.0, 26.0),
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const Text(
                                  'Read along with teacher Pip',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.volume_up,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.045),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Cloud extends StatelessWidget {
  const _Cloud({required this.width});
  final double width;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: width * 0.42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.all(Radius.elliptical(width, width * 0.5)),
      ),
    );
  }
}

class _OpChip extends StatelessWidget {
  const _OpChip(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Fredoka',
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: text == '+' ? const Color(0xFFE53935) : Colors.black87,
        ),
      ),
    );
  }
}

class _NumTile extends StatelessWidget {
  const _NumTile(
    this.text, {
    required this.size,
    required this.colors,
    this.underline = false,
  });
  final String text;
  final double size;
  final List<Color> colors;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          BoxShadow(
            color: colors.last.withValues(alpha: 0.55),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Fredoka',
              fontSize: size * 0.42,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          if (underline)
            Container(
              width: size * 0.3,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
