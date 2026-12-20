import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../find_the_friend/presentation/find_the_friend_screen.dart';
import '../../tap_the_sound/presentation/tap_the_sound_screen.dart';

/// Popin home screen, built from the Figma sample (node 47-1348):
/// Leo's Play header, welcome + streak, age selector, Logic Math & Speech
/// game cards, Books, Bed Time Stories and Treasure Map & Quests.
///
/// The two Logic, Math & Speech cards open the games:
/// YOYO (Phonics and Literacy) -> Tap the Sound,
/// ZIPPY -> Find the Friend.
class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  void _openTapTheSound(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TapTheSoundScreen(ttsService: ttsService),
      ),
    );
  }

  void _openFindTheFriend(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FindTheFriendScreen(ttsService: ttsService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final horizontalPadding = (width * 0.04).clamp(14.0, 28.0);
    final sectionGap = (height * 0.024).clamp(16.0, 28.0);
    final gameImageHeight = (height * 0.105).clamp(78.0, 112.0);
    final bookCoverHeight = (height * 0.13).clamp(96.0, 140.0);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            height * 0.012,
            horizontalPadding,
            height * 0.032,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Header(),
              const SizedBox(height: 14),
              const _WelcomeCard(),
              const SizedBox(height: 12),
              const _AgeRow(),
              SizedBox(height: sectionGap),
              const _SectionTitle(title: 'Logic, Math & Speech'),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _GameCard(
                      tag: 'Math',
                      level: 'Lv 8',
                      imageAsset: 'assets/images/home_zippy.png',
                      fallbackAsset: 'assets/images/robot.png',
                      name: 'ZIPPY',
                      subtitle: 'Mathematics and Numeracy',
                      borderColor: const Color(0xFF37B6E8),
                      tagColor: const Color(0xFF37B6E8),
                      playColor: const Color(0xFF37B6E8),
                      imageHeight: gameImageHeight,
                      onTap: () => _openFindTheFriend(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _GameCard(
                      tag: 'Phonics',
                      level: 'Lv 1',
                      imageAsset: 'assets/images/home_yoyo.png',
                      fallbackAsset: 'assets/images/yoyo_dinosaur.png',
                      name: 'YOYO',
                      subtitle: 'Phonics and Literacy',
                      borderColor: const Color(0xFFFF8A2A),
                      tagColor: const Color(0xFFFF8A2A),
                      playColor: const Color(0xFFFF8A2A),
                      imageHeight: gameImageHeight,
                      onTap: () => _openTapTheSound(context),
                    ),
                  ),
                ],
              ),
              SizedBox(height: sectionGap),
              const _SectionTitle(title: 'Books'),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _BookCard(
                      imageAsset: 'assets/images/home_book_princess.png',
                      title: 'Frances can PLAY',
                      coverHeight: bookCoverHeight,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BookCard(
                      imageAsset: 'assets/images/home_book_gillie.png',
                      title: 'Gillie can count',
                      coverHeight: bookCoverHeight,
                    ),
                  ),
                ],
              ),
              SizedBox(height: sectionGap),
              const _SectionTitle(title: 'Bed Time Stories'),
              const SizedBox(height: 10),
              Container(
                height: (height * 0.19).clamp(140.0, 210.0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4FFF2),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF57C84B), width: 2),
                ),
                child: const Text(
                  'Ongoing\nwork......',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                    height: 1.25,
                  ),
                ),
              ),
              SizedBox(height: sectionGap),
              const _TreasureSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFFFE3B3),
            border: Border.all(color: const Color(0xFFFFB25E), width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/home_avatar.png',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.face, size: 30, color: Color(0xFFFF8A2A)),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      "Leo's Play",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(width: 6),
                  _Pill(text: 'Lv1', color: Color(0xFFFF8A2A)),
                ],
              ),
              SizedBox(height: 2),
              Text(
                'Ages 2-4  •  Explorer',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3D6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFFFD98A)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, size: 16, color: Color(0xFFFFB300)),
              SizedBox(width: 4),
              Text('24', style: TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE3E3E3)),
          ),
          child: const Icon(Icons.notifications_none, size: 20),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFE0B0)),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFFFF8A2A), size: 22),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back, Leo! 👋',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 2),
                Text(
                  "Ready for today's little wonders?",
                  style: TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE9E9),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Text(
                  '🔥 Day 3',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFE53935),
                  ),
                ),
                Text(
                  'Streak',
                  style: TextStyle(fontSize: 11, color: Color(0xFFE53935)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AgeRow extends StatelessWidget {
  const _AgeRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _DropdownChip(icon: Icons.cake, label: 'Age:  2 - 3'),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _DropdownChip(icon: Icons.route, label: 'Step-by-step'),
        ),
      ],
    );
  }
}

class _DropdownChip extends StatelessWidget {
  const _DropdownChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE3E3E3)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: const Color(0xFFFF8A2A)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13.5,
              ),
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: Colors.black45,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 22,
          decoration: BoxDecoration(
            color: const Color(0xFF57C84B),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
        ),
        const Text(
          'See all',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({
    required this.tag,
    required this.level,
    required this.imageAsset,
    required this.fallbackAsset,
    required this.name,
    required this.subtitle,
    required this.borderColor,
    required this.tagColor,
    required this.playColor,
    required this.imageHeight,
    required this.onTap,
  });

  final String tag;
  final String level;
  final String imageAsset;
  final String fallbackAsset;
  final String name;
  final String subtitle;
  final Color borderColor;
  final Color tagColor;
  final Color playColor;
  final double imageHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: borderColor.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Pill(text: tag, color: tagColor),
                const Spacer(),
                Text(
                  level,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.black45,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Center(
              child: Image.asset(
                imageAsset,
                height: imageHeight,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => Image.asset(
                  fallbackAsset,
                  height: imageHeight,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 12.5, color: Colors.black54),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: playColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow, size: 17, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Play',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.star, size: 14, color: Color(0xFFFFE082)),
                  Text(
                    '+49',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.imageAsset,
    required this.title,
    required this.coverHeight,
  });

  final String imageAsset;
  final String title;
  final double coverHeight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFB9F2B0), width: 1.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imageAsset,
              height: coverHeight,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: coverHeight,
                color: const Color(0xFFFFF3D6),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.menu_book,
                  size: 44,
                  color: Color(0xFFFF8A2A),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFE4F8E0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "Let's read",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1B7A24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TreasureSection extends StatelessWidget {
  const _TreasureSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF8E24AA),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 9),
            const Expanded(
              child: Text(
                'Treasure Map & Quests',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
            ),
            const _Pill(text: 'Week 1 Map 🗺️', color: Color(0xFF8E24AA)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7B1FA2), Color(0xFF512DA8)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_stories, color: Colors.white, size: 34),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hero Sticker Album',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Collect 3 more to unlock Quest',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Open',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF512DA8),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const _QuestRow(
          icon: Icons.emoji_events,
          iconColor: Color(0xFF8E24AA),
          title: 'Rank: Starlet Scout',
          trailing: 'Level 8 award',
          progress: 0.7,
        ),
        const _QuestRow(
          icon: Icons.flag,
          iconColor: Color(0xFFE53935),
          title: 'Adventures Done',
          trailing: '2 of 12 Tasks',
          progress: 0.18,
        ),
        const _QuestRow(
          icon: Icons.workspace_premium,
          iconColor: Color(0xFFFF8A2A),
          title: 'Cup of the Month',
          trailing: 'Bronze Cup 🏆',
          progress: 0.45,
        ),
        const SizedBox(height: 4),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _DailyHabitCard()),
            SizedBox(width: 12),
            Expanded(child: _MedalBoxCard()),
          ],
        ),
      ],
    );
  }
}

class _QuestRow extends StatelessWidget {
  const _QuestRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.trailing,
    required this.progress,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String trailing;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF0E6F6)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: iconColor),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                trailing,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 9),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              color: iconColor,
              backgroundColor: const Color(0xFFF3E5F5),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyHabitCard extends StatelessWidget {
  const _DailyHabitCard();

  @override
  Widget build(BuildContext context) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S'];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFE9B0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Habit',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14.5),
          ),
          const SizedBox(height: 2),
          const Text(
            '5 min playtime',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (var i = 0; i < days.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < 3
                        ? const Color(0xFF57C84B)
                        : const Color(0xFFFFE9B0),
                  ),
                  child: Text(
                    days[i],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: i < 3 ? Colors.white : Colors.black54,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _MedalBoxCard extends StatelessWidget {
  const _MedalBoxCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE3E3E3)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Medal Box',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14.5),
                ),
              ),
              Text('🏅'),
            ],
          ),
          SizedBox(height: 6),
          Text(
            '🏆  4 / 20 Badges',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            'Trophy Room  >',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
