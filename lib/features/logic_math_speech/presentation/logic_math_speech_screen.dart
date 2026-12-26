import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../find_the_friend/presentation/find_the_friend_screen.dart';
import '../../mr_jangles_stories/presentation/mr_jangles_stories_screen.dart';
import '../../repeat_after_me/presentation/repeat_after_me_screen.dart';
import '../../tap_the_sound/presentation/tap_the_sound_screen.dart';
import '../../word_bubble_pop/presentation/word_bubble_pop_screen.dart';
import '../data/logic_games_data.dart';
import '../domain/logic_game.dart';
import 'widgets/logic_game_card.dart';

/// Opens the game behind a Logic, Math & Speech card.
/// YOYO -> Tap the Sound, ZIPPY -> Find the Friend,
/// The Popins -> Repeat After Me, the rest are not built yet.
void openLogicGame(
  BuildContext context,
  LogicGame game,
  TtsService ttsService,
) {
  if (game.name == 'YOYO') {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TapTheSoundScreen(ttsService: ttsService),
      ),
    );
  } else if (game.name == 'ZIPPY') {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FindTheFriendScreen(ttsService: ttsService),
      ),
    );
  } else if (game.name == 'Mr. Jangles') {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MrJanglesStoriesScreen(ttsService: ttsService),
      ),
    );
  } else if (game.name == 'Word Bubble Pop') {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WordBubblePopScreen(ttsService: ttsService),
      ),
    );
  } else if (game.name == 'The Popins') {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RepeatAfterMeScreen(ttsService: ttsService),
      ),
    );
  } else {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${game.name} coming soon!')));
  }
}

/// Full Logic, Math & Speech screen from the sample:
/// back button, title, search field and a 2-column card grid.
class LogicMathSpeechScreen extends StatefulWidget {
  const LogicMathSpeechScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<LogicMathSpeechScreen> createState() => _LogicMathSpeechScreenState();
}

class _LogicMathSpeechScreenState extends State<LogicMathSpeechScreen> {
  String _query = '';

  List<LogicGame> get _games {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return logicGames;
    return logicGames
        .where(
          (g) =>
              g.name.toLowerCase().contains(q) ||
              g.subtitle.toLowerCase().contains(q) ||
              g.tag.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final games = _games;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (width * 0.045).clamp(16.0, 28.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: height * 0.012),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: (width * 0.12).clamp(42.0, 54.0),
                      height: (width * 0.12).clamp(42.0, 54.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF57C84B),
                          width: 2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFB9F2B0),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.04),
                  Expanded(
                    child: Text(
                      'Logic, Math & Speech',
                      style: TextStyle(
                        fontSize: (width * 0.055).clamp(19.0, 25.0),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search here...',
                  hintStyle: const TextStyle(color: Colors.black38),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.016,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFB9F2B0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xFF57C84B),
                      width: 2,
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              Expanded(
                child: games.isEmpty
                    ? const Center(child: Text('No game found'))
                    : GridView.builder(
                        padding: EdgeInsets.only(bottom: height * 0.03),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: width > 600 ? 3 : 2,
                          crossAxisSpacing: width * 0.035,
                          mainAxisSpacing: height * 0.018,
                          mainAxisExtent: (height * 0.36).clamp(285.0, 345.0),
                        ),
                        itemCount: games.length,
                        itemBuilder: (context, index) {
                          final game = games[index];
                          return LogicGameCard(
                            game: game,
                            onTap: () =>
                                openLogicGame(context, game, widget.ttsService),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
