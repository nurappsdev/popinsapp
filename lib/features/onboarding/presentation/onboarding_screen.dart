import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/presentation/create_account_screen.dart';
import '../../home/presentation/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (width * 0.035).clamp(12.0, 20.0),
          ),
          child: Column(
            children: [
              SizedBox(height: height * 0.008),
              _Collage(collageHeight: (height * 0.5).clamp(330.0, 460.0)),
              SizedBox(height: height * 0.035),
              Text(
                'Play, Learn, & Grow',
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  fontSize: (width * 0.082).clamp(28.0, 36.0),
                  fontWeight: FontWeight.w900,
                  color: AppColors.darkGreen,
                ),
              ),
              SizedBox(height: height * 0.014),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Text(
                  'Turn every game into a fun learning adventure.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17.5,
                    height: 1.35,
                    color: Colors.black87,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.07),
                child: Column(
                  children: [
                    _GradientButton(
                      label: "Let's Get Start",
                      colors: const [Color(0xFF4CC94F), Color(0xFF1E9E2A)],
                      onTap: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => HomeScreen(ttsService: ttsService),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.018),
                    _GradientButton(
                      label: 'Create Account',
                      colors: const [Color(0xFFFFB25E), Color(0xFFFF8A2A)],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              CreateAccountScreen(ttsService: ttsService),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.045),
            ],
          ),
        ),
      ),
    );
  }
}

class _Collage extends StatelessWidget {
  const _Collage({required this.collageHeight});

  final double collageHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: collageHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // left column
          Expanded(
            flex: 11,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFB9F2B0), Color(0xFF57C84B)],
                      ),
                      borderRadius: BorderRadius.circular(36),
                    ),
                    padding: const EdgeInsets.fromLTRB(18, 20, 10, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Play &\nLearn!',
                          style: TextStyle(
                            fontFamily: 'Fredoka',
                            fontSize: 31,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        Spacer(),
                        Center(
                          child: Image.asset(
                            'assets/images/yoyo_dinosaur.png',
                            height: 185,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF146B1C),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFFFF8A2A),
                        child: Icon(
                          Icons.sports_esports,
                          size: 24,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Games !',
                        style: TextStyle(
                          fontFamily: 'Fredoka',
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // right column
          Expanded(
            flex: 9,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFB9F2B0), Color(0xFF57C84B)],
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/robot.png',
                          height: 145,
                          fit: BoxFit.contain,
                        ),
                        Spacer(),
                        Text(
                          'Take Challenge',
                          style: TextStyle(
                            fontFamily: 'Fredoka',
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFFD8F3DC),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/kangaroo.png',
                        height: 155,
                        fit: BoxFit.contain,
                      ),
                    ),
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

class _GradientButton extends StatelessWidget {
  const _GradientButton({
    required this.label,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: colors.last.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
