import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';

/// Mr Jangles Stories: level list + Level 1 sentence puzzle.
/// Tap the correct word to go to the next step; wrong word shows error.
class MrJanglesStoriesScreen extends StatelessWidget {
  const MrJanglesStoriesScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final levels = <(String, String, String, String, IconData, Color)>[
      (
        'Level -1',
        'Ready to claim!',
        'COMPLETED',
        'Claim',
        Icons.emoji_events,
        const Color(0xFF2EAB3B),
      ),
      (
        'Level -2',
        '2 / 10 Word Explorer',
        '+30 XP',
        'Play',
        Icons.looks,
        const Color(0xFF37B6E8),
      ),
      (
        'Level -3',
        '6 / 10 Sentence Builder',
        '+50 XP',
        'Play',
        Icons.rocket_launch,
        const Color(0xFFFF8A2A),
      ),
      (
        'Level -4',
        '5 / 10 Phrase Master',
        '+40 XP',
        'Play',
        Icons.favorite,
        const Color(0xFFE5397A),
      ),
      (
        'Level -5',
        '5 / 10 Story Creator',
        '+40 XP',
        'Play',
        Icons.auto_awesome,
        const Color(0xFFFFB300),
      ),
      (
        'Level -6',
        '5 / 10 Advanced Storyteller',
        '+40 XP',
        'Play',
        Icons.menu_book,
        const Color(0xFF8E6B00),
      ),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              Row(
                children: [
                  _back(context),
                  Expanded(
                    child: Text(
                      'Mr Jangles Stories',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: (width * 0.055).clamp(20.0, 26.0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 46),
                ],
              ),
              Image.asset(
                'assets/images/jangles_cat.png',
                height: height * 0.17,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    const Text('🐱', style: TextStyle(fontSize: 90)),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4FBF4),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD8F3DC)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2EAB3B),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.local_fire_department,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '7-Day Super Streak!  MAX',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Fredoka',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Learn Through Words, Grow Through Stories.',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 13,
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
                        color: const Color(0xFFDFF5DF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Text('🎁', style: TextStyle(fontSize: 26)),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Streak Chest Ready!',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Fredoka',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  'Where Young Minds Become Storytellers.',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _greenBtn('🔒 Open', () {}),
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
                    color: Color(0xFF0B7A24),
                    size: 20,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Game Level',
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF9F0),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '1 of 6 Done ⭐',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF0B7A24),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.012),
              for (var i = 0; i < levels.length; i++) ...[
                _levelCard(context, width, levels[i], i),
                SizedBox(height: height * 0.012),
              ],
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  Widget _levelCard(
    BuildContext context,
    double width,
    (String, String, String, String, IconData, Color) level,
    int i,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: i == 0 ? const Color(0xFF2EAB3B) : const Color(0xFFE4EFE4),
          width: i == 0 ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: level.$6.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(level.$5, color: level.$6, size: 30),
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
                        level.$1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Fredoka',
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: i == 0
                            ? const Color(0xFF2EAB3B)
                            : const Color(0xFFFFF3D6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        level.$3,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: i == 0
                              ? Colors.white
                              : const Color(0xFFB26A00),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  level.$2,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: i == 0
                        ? 1
                        : (i == 1
                              ? 0.2
                              : i == 2
                              ? 0.6
                              : 0.5),
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE8F2E8),
                    color: level.$6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _greenBtn(level.$4, () {
            if (i < 6) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SentencePuzzleScreen(
                    ttsService: ttsService,
                    puzzles: [
                      SentencePuzzleScreen.level1,
                      SentencePuzzleScreen.level2,
                      SentencePuzzleScreen.level3,
                      SentencePuzzleScreen.level4,
                      SentencePuzzleScreen.level5,
                      SentencePuzzleScreen.level6,
                    ][i],
                    levelName: 'Level ${i + 1}',
                  ),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${level.$1} coming soon!')),
              );
            }
          }),
        ],
      ),
    );
  }

  Widget _greenBtn(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1E9E2A).withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Fredoka',
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _back(BuildContext context) {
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
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}

class JanglesPuzzle {
  const JanglesPuzzle(
    this.before,
    this.after,
    this.answer,
    this.options,
    this.emoji,
    this.asset, {
    this.middle = '',
    this.answer2,
    this.middle2 = '',
    this.answer3,
    this.middle3 = '',
    this.answer4,
    this.middle4 = '',
    this.answer5,
  });
  final String before;
  final String after;
  final String answer;
  final List<String> options;
  final String emoji;
  final String? asset;
  final String middle;
  final String? answer2;
  final String middle2;
  final String? answer3;
  final String middle3;
  final String? answer4;
  final String middle4;
  final String? answer5;
  List<String> get answers => [answer, ?answer2, ?answer3, ?answer4, ?answer5];
  List<String> get middles => [middle, middle2, middle3, middle4];
  String get sentence {
    final parts = <String>[before, answer.toLowerCase()];
    final mids = middles;
    for (var i = 1; i < answers.length; i++) {
      parts.addAll([mids[i - 1], answers[i].toLowerCase()]);
    }
    parts.add(after);
    return parts.where((e) => e.isNotEmpty).join(' ');
  }
}

/// Level 1: 10 sentence puzzles. Correct word -> next step.
/// Wrong word -> error, stay on the same step.
class SentencePuzzleScreen extends StatefulWidget {
  const SentencePuzzleScreen({
    required this.ttsService,
    this.puzzles = level1,
    this.levelName = 'Level 1',
    super.key,
  });

  final TtsService ttsService;
  final List<JanglesPuzzle> puzzles;
  final String levelName;

  static const level1 = <JanglesPuzzle>[
    JanglesPuzzle(
      'A',
      'sat on the mat.',
      'Cat',
      ['Cat', 'Rat', 'Hat'],
      '🐱',
      'assets/images/jangles_puzzle_cat.png',
    ),
    JanglesPuzzle(
      'The',
      'can run fast.',
      'Dog',
      ['Cat', 'Dog', 'Hat'],
      '🐶',
      'assets/images/find_dog.png',
    ),
    JanglesPuzzle(
      'I see the big',
      '',
      'Bus',
      ['Cat', 'Bus', 'Hat'],
      '🚌',
      'assets/images/jangles_bus.png',
    ),
    JanglesPuzzle(
      'The',
      'is in the sky',
      'Sun',
      ['Cat', 'Sun', 'Hat'],
      '☀️',
      'assets/images/find_sun.png',
    ),
    JanglesPuzzle(
      'A',
      'sits on the log.',
      'Bug',
      ['Cat', 'Bug', 'Hat'],
      '🦗',
      'assets/images/jangles_bug.png',
    ),
    JanglesPuzzle(
      'The',
      'has a red top.',
      'Cap',
      ['Cat', 'Bug', 'Cap'],
      '🧢',
      'assets/images/jangles_cap.png',
    ),
    JanglesPuzzle(
      'I can eat a',
      '',
      'Pie',
      ['Pie', 'Bug', 'Cap'],
      '🥧',
      'assets/images/jangles_pie.png',
    ),
    JanglesPuzzle(
      'The',
      'is on the bed.',
      'Hat',
      ['Cat', 'Bug', 'Hat'],
      '👒',
      'assets/images/jangles_hat.png',
    ),
    JanglesPuzzle(
      'A',
      'swims in the pond.',
      'Fish',
      ['Fish', 'Bug', 'Hat'],
      '🐠',
      'assets/images/jangles_fish.png',
    ),
    JanglesPuzzle(
      'The',
      'is very big.',
      'Cow',
      ['Cow', 'Bug', 'Hat'],
      '🐮',
      'assets/images/find_cow.png',
    ),
  ];

  static const level2 = <JanglesPuzzle>[
    JanglesPuzzle(
      'The',
      'can jump high.',
      'Frog',
      ['Cat', 'Frog', 'Hat'],
      '🐸',
      'assets/images/jangles_frog.png',
    ),
    JanglesPuzzle(
      'A',
      'flies in the sky.',
      'bird',
      ['Cat', 'bird', 'Hat'],
      '🐦',
      'assets/images/jangles_bird.png',
    ),
    JanglesPuzzle(
      'The',
      'swims in the lake.',
      'Duck',
      ['Duck', 'monkey', 'Hat'],
      '🦆',
      'assets/images/jangles_duck.png',
    ),
    JanglesPuzzle(
      'I see the',
      'at night.',
      'Moon',
      ['Cat', 'monkey', 'Moon'],
      '🌙',
      'assets/images/jangles_moon.png',
    ),
    JanglesPuzzle(
      'The',
      'is on the tree.',
      'Leaf',
      ['Leaf', 'monkey', 'Hat'],
      '🍃',
      'assets/images/jangles_leaf.png',
    ),
    JanglesPuzzle(
      'A',
      'runs in the field.',
      'Horse',
      ['Horse', 'monkey', 'Hat'],
      '🐴',
      'assets/images/jangles_horse.png',
    ),
    JanglesPuzzle(
      'The',
      'is very sweet.',
      'Apple',
      ['Apple', 'monkey', 'Hat'],
      '🍎',
      'assets/images/jangles_apple.png',
    ),
    JanglesPuzzle(
      'A',
      'has a long tail.',
      'mouse',
      ['mouse', 'Frog', 'Hat'],
      '🐭',
      'assets/images/jangles_mouse.png',
    ),
    JanglesPuzzle(
      'The',
      'is in the sea.',
      'Whale',
      ['Whale', 'monkey', 'Hat'],
      '🐳',
      'assets/images/jangles_whale.png',
    ),
    JanglesPuzzle(
      'I can ride my',
      '',
      'Bike',
      ['Bike', 'monkey', 'Hat'],
      '🏍️',
      'assets/images/jangles_bike.png',
    ),
  ];

  static const level3 = <JanglesPuzzle>[
    JanglesPuzzle(
      'The',
      'is in the sea.',
      'Whale',
      ['Whale', 'monkey', 'Hat'],
      '🐳',
      'assets/images/jangles_whale.png',
    ),
    JanglesPuzzle(
      'A',
      'climbs up the tree.',
      'Monkey',
      ['Monkey', 'Frog', 'Hat'],
      '🐵',
      'assets/images/jangles_monkey.png',
    ),
    JanglesPuzzle(
      'The',
      'shines at night',
      'Star',
      ['Star', 'Frog', 'Hat'],
      '⭐',
      'assets/images/jangles_star.png',
    ),
    JanglesPuzzle(
      'I like to eat',
      'for lunch.',
      'Bread',
      ['Bread', 'Frog', 'Hat'],
      '🍞',
      'assets/images/jangles_bread.png',
    ),
    JanglesPuzzle(
      'The',
      'is on the garden.',
      'Flower',
      ['Flower', 'Frog', 'Hat'],
      '🌸',
      'assets/images/jangles_flower.png',
    ),
    JanglesPuzzle(
      'A',
      'has long neck.',
      'Giraffe',
      ['Giraffe', 'Frog', 'Hat'],
      '🦒',
      'assets/images/jangles_giraffe.png',
    ),
    JanglesPuzzle(
      'The',
      'is very cold.',
      'Water',
      ['Water', 'Frog', 'Hat'],
      '💧',
      'assets/images/jangles_water.png',
    ),
    JanglesPuzzle(
      'The',
      'is very soft.',
      'Pillow',
      ['Pillow', 'Frog', 'Hat'],
      '🛏️',
      'assets/images/jangles_pillow.png',
    ),
    JanglesPuzzle(
      'The',
      'lives in the forest.',
      'Rabbit',
      ['Rabbit', 'Frog', 'Hat'],
      '🐰',
      'assets/images/jangles_rabbit.png',
    ),
    JanglesPuzzle(
      'The',
      'is on the table.',
      'Pencil',
      ['Pencil', 'Frog', 'Hat'],
      '✏️',
      'assets/images/jangles_pencil.png',
    ),
  ];

  /// Level 4: two DROP WORD blanks. Tap both correct words in order;
  /// wrong word shows error. No picture card in Figma.
  static const level4 = <JanglesPuzzle>[
    JanglesPuzzle(
      'The',
      '',
      'Grumpy',
      ['Grumpy', 'Sleep', 'Hat'],
      '',
      null,
      middle: 'dragon likes to',
      answer2: 'Sleep',
    ),
    JanglesPuzzle(
      'A',
      'fast.',
      'happy',
      ['happy', 'run', 'Hat'],
      '',
      null,
      middle: 'rabit can',
      answer2: 'run',
    ),
    JanglesPuzzle(
      'The',
      '',
      'Sleepy',
      ['Sleepy', 'Chair', 'Hat'],
      '',
      null,
      middle: 'cats sits on the',
      answer2: 'Chair',
    ),
    JanglesPuzzle(
      'My',
      'in the park.',
      'Playful',
      ['Playful', 'Play', 'Hat'],
      '',
      null,
      middle: 'dog likes to',
      answer2: 'Play',
    ),
    JanglesPuzzle(
      'The',
      'song.',
      'Little',
      ['Little', 'Happy', 'Hat'],
      '',
      null,
      middle: 'birds sing a',
      answer2: 'Happy',
    ),
    JanglesPuzzle(
      'A',
      'water.',
      'Golden',
      ['Golden', 'Blue', 'Hat'],
      '',
      null,
      middle: 'fish swims In the',
      answer2: 'Blue',
    ),
    JanglesPuzzle(
      'The',
      'honey.',
      'Hungry',
      ['Hungry', 'Sweet', 'Hat'],
      '',
      null,
      middle: 'bear eats',
      answer2: 'Sweet',
    ),
    JanglesPuzzle(
      'A',
      'leaf.',
      'Green',
      ['Green', 'Big', 'Hat'],
      '',
      null,
      middle: 'frog jump on the',
      answer2: 'Big',
    ),
    JanglesPuzzle(
      'The',
      '',
      'Wise',
      ['Wise', 'Night', 'Hat'],
      '',
      null,
      middle: 'flies at',
      answer2: 'Night',
    ),
    JanglesPuzzle(
      'The',
      '',
      'Slow',
      ['Slow', 'Slowly', 'Hat'],
      '',
      null,
      middle: 'turtle walks very',
      answer2: 'Slowly',
    ),
  ];

  /// Level 5: story sentences with three DROP WORD blanks.
  /// Tap the three correct words in order; wrong word says wrong
  /// and stays; all three right speaks the full sentence, then next.
  static const level5 = <JanglesPuzzle>[
    JanglesPuzzle(
      'One sunny morning, Mr went to the',
      '',
      'Garden',
      ['Garden', 'Colorful', 'Dance'],
      '',
      null,
      middle: '. He saw a',
      answer2: 'Colorful',
      middle2: 'butterfly. It began to',
      answer3: 'Dance',
    ),
    JanglesPuzzle(
      'Mr Jangles found a',
      '.',
      'Small',
      ['Small', 'Golden', 'Smiled'],
      '',
      null,
      middle: 'box. Inside was a',
      answer2: 'Golden',
      middle2: 'Key He opened the door and',
      answer3: 'Smiled',
    ),
    JanglesPuzzle(
      'A',
      'bird fly by.',
      'Sleepy',
      ['Sleepy', 'Fence', 'Little'],
      '',
      null,
      middle: 'cat sat on the',
      answer2: 'Fence',
      middle2: '. It watched a',
      answer3: 'Little',
    ),
    JanglesPuzzle(
      'Mr Jangles picked a',
      '!"',
      'Pretty',
      ['Pretty', 'Happy', 'Thank you'],
      '',
      null,
      middle: 'flower. He gave it to a',
      answer2: 'Happy',
      middle2: 'girl. She said, "',
      answer3: 'Thank you',
    ),
    JanglesPuzzle(
      'The',
      'tea.',
      'Sleepy',
      ['Sleepy', 'Fence', 'Little'],
      '',
      null,
      middle: 'sun rose over the',
      answer2: 'Fence',
      middle2: '. Mr Jangles drank his',
      answer3: 'Little',
    ),
    JanglesPuzzle(
      'A',
      'fly.',
      'green',
      ['green', 'Pond', 'Tiny'],
      '',
      null,
      middle: 'frog sat by the',
      answer2: 'Pond',
      middle2: '. It caught a',
      answer3: 'Tiny',
    ),
    JanglesPuzzle(
      'Mr Jangles baked a',
      'it with friends.',
      'big',
      ['big', 'Pink', 'Shared'],
      '',
      null,
      middle: 'cake. He added',
      answer2: 'Pink',
      middle2: 'icing. Then he',
      answer3: 'Shared',
    ),
    JanglesPuzzle(
      'The',
      '',
      'Cold',
      ['Cold', 'Trees', 'Warm'],
      '',
      null,
      middle: 'wind blew through the',
      answer2: 'Trees',
      middle2: '. Mr Jangles put on his Mr Jangles put on his',
      answer3: 'Warm',
    ),
    JanglesPuzzle(
      'A',
      'carrot.',
      'Small',
      ['Small', 'Field', 'Crunchy'],
      '',
      null,
      middle: 'rabbit hopped across the',
      answer2: 'Field',
      middle2: '. It found a',
      answer3: 'Crunchy',
    ),
    JanglesPuzzle(
      'Mr Jangles read a',
      'it very much.',
      'funny',
      ['funny', 'Friend', 'loved'],
      '',
      null,
      middle: 'book. The story was about a',
      answer2: 'Friend',
      middle2: 'dragon. He',
      answer3: 'loved',
    ),
  ];

  /// Level 6: four DROP WORD blanks (first story five).
  static const level6 = <JanglesPuzzle>[
    JanglesPuzzle(
      'The',
      '!',
      'Elephant',
      ['Elephant', 'Mountain', 'Colorful', 'Waterfall', 'Wonderful'],
      '',
      null,
      middle: 'climbed the',
      answer2: 'Mountain',
      middle2: 'and saw a',
      answer3: 'Colorful',
      middle3: 'butterfly beside the',
      answer4: 'Waterfall',
      middle4: '. She felt',
      answer5: 'Wonderful',
    ),
    JanglesPuzzle(
      'The',
      '.',
      'Astronaut',
      ['Astronaut', 'Mountain', 'Beautiful', 'Excited'],
      '',
      null,
      middle: 'travelled to the',
      answer2: 'Mountain',
      middle2: 'to find a',
      answer3: 'Beautiful',
      middle3: 'treasure. He felt very',
      answer4: 'Excited',
    ),
    JanglesPuzzle(
      'A',
      'every morning.',
      'Beautiful',
      ['Beautiful', 'Enormous', 'Dance', 'Garden'],
      '',
      null,
      middle: 'princess lived in a',
      answer2: 'Enormous',
      middle2: 'castle. She loved to',
      answer3: 'Dance',
      middle3: 'in the',
      answer4: 'Garden',
    ),
    JanglesPuzzle(
      'The',
      '.',
      'Dolphin',
      ['Dolphin', 'Waterfall', 'Colorful', 'Mountain'],
      '',
      null,
      middle: 'swam past the',
      answer2: 'Waterfall',
      middle2: 'and saw a',
      answer3: 'Colorful',
      middle3: 'fish near the',
      answer4: 'Mountain',
    ),
    JanglesPuzzle(
      'Mr Jangles packed his',
      '.',
      'Backpack',
      ['Backpack', 'Mountain', 'Wonderful', 'Waterfall'],
      '',
      null,
      middle: 'and climbed the',
      answer2: 'Mountain',
      middle2: '. At the top he saw a',
      answer3: 'Wonderful',
      answer4: 'Waterfall',
    ),
    JanglesPuzzle(
      'The',
      '.',
      'Colourful',
      ['Colourful', 'Garden', 'Beautiful', 'Waterfall'],
      '',
      null,
      middle: 'butterfly flew over the',
      answer2: 'Garden',
      middle2: 'and landed on a',
      answer3: 'Beautiful',
      middle3: 'flower near the',
      answer4: 'Waterfall',
    ),
    JanglesPuzzle(
      'The',
      '.',
      'Enormous',
      ['Enormous', 'Garden', 'Waterfall', 'Wonderful'],
      '',
      null,
      middle: 'elephant walked through the',
      answer2: 'Garden',
      middle2: 'and drank from the',
      answer3: 'Waterfall',
      middle3: '. It felt',
      answer4: 'Wonderful',
    ),
    JanglesPuzzle(
      'An',
      '.',
      'Astronaut',
      ['Astronaut', 'Mountain', 'Colorful', 'Excited'],
      '',
      null,
      middle: 'landed on the',
      answer2: 'Mountain',
      middle2: 'and planted a',
      answer3: 'Colorful',
      middle3: 'flag. Everyone felt',
      answer4: 'Excited',
    ),
    JanglesPuzzle(
      'The',
      '.',
      'Beautiful',
      ['Beautiful', 'Wonderful', 'Waterfall', 'Midnight'],
      '',
      null,
      middle: 'princess wore a',
      answer2: 'Wonderful',
      middle2: 'dress and danced beside the',
      answer3: 'Waterfall',
      middle3: 'at',
      answer4: 'Midnight',
    ),
    JanglesPuzzle(
      'The',
      'hidden inside.',
      'Energetic',
      ['Energetic', 'Enormous', 'Beautiful', 'Telephone'],
      '',
      null,
      middle: 'squirrel climbed the',
      answer2: 'Enormous',
      middle2: 'tree and found a',
      answer3: 'Beautiful',
      answer4: 'Telephone',
    ),
  ];

  @override
  State<SentencePuzzleScreen> createState() => _SentencePuzzleScreenState();
}

class _SentencePuzzleScreenState extends State<SentencePuzzleScreen> {
  int _index = 0;
  String? _wrong;
  bool _correct = false;
  int _filled = 0;

  JanglesPuzzle get _p => widget.puzzles[_index];

  /// Options shuffled (age-pore) so correct words are not serial.
  /// Same shuffle for a puzzle every rebuild.
  List<String> get _options {
    if (_p.answers.length < 2) return _p.options;
    final n = _p.options.length;
    // Guaranteed age-pore order, different on every screen.
    final shift = (_index % (n - 1)) + 1;
    var list = [for (var i = 0; i < n; i++) _p.options[(i + shift) % n]];
    if (_index.isEven) list = list.reversed.toList();
    if (list.take(_p.answers.length).join() == _p.answers.join()) {
      list = [...list.sublist(1), list.first];
    }
    return list;
  }

  void _choose(String word) {
    if (_correct) return;
    final expected = _p.answers[_filled];
    if (word == expected) {
      final total = _p.answers.length;
      setState(() {
        _filled++;
        _wrong = null;
        _correct = _filled >= total;
      });
      if (!_correct) {
        widget.ttsService.speak('Good! One more word!');
        return;
      }
      // Stay on this screen until the sentence voice finishes.
      widget.ttsService.speakAndWait('Correct! ${_p.sentence}').then((_) {
        if (!mounted) return;
        if (_index + 1 >= widget.puzzles.length) {
          widget.ttsService.speak('Well done! ${widget.levelName} complete!');
          Navigator.of(context).pop();
        } else {
          setState(() {
            _index++;
            _correct = false;
            _filled = 0;
          });
        }
      });
    } else {
      setState(() => _wrong = word);
      widget.ttsService.speak('Wrong! Try again. Find the right word!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final colors = [
      const Color(0xFF1E9E2A),
      const Color(0xFFFF8A2A),
      const Color(0xFF1E9EBC),
    ];
    return Scaffold(
      body: Stack(
        children: [
          // Sky like Figma: light blue with white clouds (megh).
          const Positioned.fill(child: ColoredBox(color: Color(0xFF8EDCF5))),
          Positioned(
            right: -width * 0.18,
            top: height * 0.09,
            child: _cloud(width * 0.72),
          ),
          Positioned(
            left: -width * 0.22,
            top: height * 0.30,
            child: _cloud(width * 0.62),
          ),
          Positioned(
            right: width * 0.06,
            top: height * 0.42,
            child: const Text('⭐', style: TextStyle(fontSize: 26)),
          ),
          // Green hills at the bottom like Figma.
          Positioned(
            left: -width * 0.25,
            right: -width * 0.25,
            bottom: -height * 0.10,
            child: Container(
              height: height * 0.24,
              decoration: const BoxDecoration(
                color: Color(0xFF7ED957),
                borderRadius: BorderRadius.vertical(
                  top: Radius.elliptical(320, 90),
                ),
              ),
            ),
          ),
          Positioned(
            left: -width * 0.3,
            right: -width * 0.3,
            bottom: -height * 0.13,
            child: Container(
              height: height * 0.20,
              decoration: const BoxDecoration(
                color: Color(0xFF3FAE2A),
                borderRadius: BorderRadius.vertical(
                  top: Radius.elliptical(340, 80),
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: Container(
                                width: 46,
                                height: 46,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: const Icon(Icons.arrow_back),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  children: [
                                    const Text(
                                      '😺',
                                      style: TextStyle(fontSize: 20),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: LinearProgressIndicator(
                                          value:
                                              (_index + (_correct ? 1 : 0)) /
                                              widget.puzzles.length,
                                          minHeight: 14,
                                          backgroundColor: const Color(
                                            0xFFE0F2E0,
                                          ),
                                          color: const Color(0xFF2EAB3B),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      '⭐',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                '💎 120',
                                style: TextStyle(
                                  fontFamily: 'Fredoka',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.035),
                        if (_p.asset != null || _p.emoji.isNotEmpty)
                          Container(
                            width: width * 0.58,
                            height: width * 0.58,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(38),
                              border: Border.all(
                                color: const Color(0xFF7ED957),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(width * 0.05),
                            child: _p.asset != null
                                ? Image.asset(_p.asset!, fit: BoxFit.contain)
                                : Center(
                                    child: Text(
                                      _p.emoji,
                                      style: TextStyle(fontSize: width * 0.3),
                                    ),
                                  ),
                          ),
                        if (_p.asset == null && _p.emoji.isEmpty)
                          SizedBox(
                            height:
                                height *
                                (_p.answers.length >= 4
                                    ? 0.005
                                    : _p.answers.length == 3
                                    ? 0.08
                                    : 0.16),
                          ),
                        SizedBox(height: height * 0.025),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '✏️ Find the right word!',
                              style: TextStyle(
                                fontFamily: 'Fredoka',
                                fontSize: 13,
                                color: Color(0xFFB26A00),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                top: -32,
                                left: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF8A2A),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Text(
                                    '⭐ SENTENCE PUZZLE',
                                    style: TextStyle(
                                      fontFamily: 'Fredoka',
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  for (final w in _p.before.split(' '))
                                    _wordChip(w),
                                  for (
                                    var i = 0;
                                    i < _p.answers.length;
                                    i++
                                  ) ...[
                                    _dropChip(i),
                                    if (i < _p.middles.length &&
                                        _p.middles[i].isNotEmpty)
                                      for (final w in _p.middles[i].split(' '))
                                        _wordChip(w),
                                  ],
                                  if (_p.after.isNotEmpty)
                                    for (final w in _p.after.split(' '))
                                      _wordChip(w),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (_wrong != null) ...[
                          SizedBox(height: height * 0.012),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE3E3),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFFE53935),
                              ),
                            ),
                            child: Text(
                              '❌ Oops! "$_wrong" is not right. Try again!',
                              style: const TextStyle(
                                fontFamily: 'Fredoka',
                                color: Color(0xFFB71C1C),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                        if (_correct) ...[
                          SizedBox(height: height * 0.012),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDFF5DF),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFF2EAB3B),
                              ),
                            ),
                            child: const Text(
                              '✅ Correct! Next step...',
                              style: TextStyle(
                                fontFamily: 'Fredoka',
                                color: Color(0xFF0B7A24),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: height * 0.02),
                        if (_options.length <= 3)
                          Row(
                            children: [
                              for (var i = 0; i < _options.length; i++) ...[
                                Expanded(
                                  child: _optionBtn(
                                    _options[i],
                                    colors[i % 3],
                                    width,
                                  ),
                                ),
                                if (i < _options.length - 1)
                                  SizedBox(width: width * 0.03),
                              ],
                            ],
                          )
                        else
                          Wrap(
                            spacing: width * 0.03,
                            runSpacing: height * 0.014,
                            children: [
                              for (var i = 0; i < _options.length; i++)
                                SizedBox(
                                  width:
                                      i == _p.options.length - 1 &&
                                          _p.options.length.isOdd
                                      ? width * 0.9
                                      : width * 0.435,
                                  child: _optionBtn(
                                    _options[i],
                                    i == _options.length - 1 &&
                                            _options.length.isOdd
                                        ? const Color(0xFF1E9EBC)
                                        : (i.isEven
                                              ? const Color(0xFF1E9E2A)
                                              : const Color(0xFFFF8A2A)),
                                    width,
                                  ),
                                ),
                            ],
                          ),
                        SizedBox(height: height * 0.018),
                        GestureDetector(
                          onTap: () => widget.ttsService.speak(_p.sentence),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              vertical: height * 0.018,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
                              ),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF1E9E2A,
                                  ).withValues(alpha: 0.45),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Column(
                                    children: [
                                      Text(
                                        'Tap to hear the sentence!',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: 'Fredoka',
                                          color: Colors.white,
                                          fontSize: (width * 0.05).clamp(
                                            17.0,
                                            22.0,
                                          ),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const Text(
                                        'Read along with teacher Pip',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withValues(alpha: 0.25),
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
                        SizedBox(height: height * 0.025),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cloud(double w) {
    return SizedBox(
      width: w,
      height: w * 0.42,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: Container(
              width: w * 0.62,
              height: w * 0.30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(w * 0.15),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: w * 0.58,
              height: w * 0.34,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(w * 0.17),
              ),
            ),
          ),
          Positioned(
            left: w * 0.22,
            top: 0,
            child: Container(
              width: w * 0.5,
              height: w * 0.34,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(w * 0.17),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _wordChip(String w) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E8E0)),
      ),
      child: Text(
        w,
        style: const TextStyle(
          fontFamily: 'Fredoka',
          fontSize: 21,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _dropChip(int slot) {
    final filled = _filled > slot;
    final word = _p.answers[slot];
    const chipColors = [
      Color(0xFF2EAB3B),
      Color(0xFFFF8A2A),
      Color(0xFF2EAB3B),
      Color(0xFF1E9EBC),
      Color(0xFF9B30D9),
    ];
    final chipColor = chipColors[slot % chipColors.length];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: filled ? const Color(0xFFDFF5DF) : const Color(0xFFEFF9F0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _wrong != null && !filled
              ? const Color(0xFFE53935)
              : chipColor,
          width: 2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            filled ? word : '? *',
            style: TextStyle(
              fontFamily: 'Fredoka',
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: filled ? const Color(0xFF0B7A24) : Colors.black87,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
            decoration: BoxDecoration(
              color: chipColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'DROP WORD',
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionBtn(String word, Color color, double width) {
    final isWrong = _wrong == word;
    final isCorrect = _p.answers.take(_filled).contains(word);
    return GestureDetector(
      onTap: () => _choose(word),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              vertical:
                  width *
                  (_p.options.length > 3
                      ? 0.05
                      : _p.answers.length >= 3
                      ? 0.065
                      : 0.095),
            ),
            decoration: BoxDecoration(
              color: isWrong ? const Color(0xFFE53935) : color,
              borderRadius: BorderRadius.circular(30),
              border: isCorrect
                  ? Border.all(color: Colors.white, width: 4)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.45),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(
              child: Text(
                word,
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  color: Colors.white,
                  fontSize: (width * 0.062).clamp(22.0, 30.0),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Positioned(
            top: -8,
            right: -4,
            child: GestureDetector(
              onTap: () => widget.ttsService.speak(word),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFF8A2A),
                ),
                child: const Icon(
                  Icons.volume_up,
                  color: Colors.white,
                  size: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
