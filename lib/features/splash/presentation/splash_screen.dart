import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../onboarding/presentation/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => OnboardingScreen(ttsService: widget.ttsService),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            const _PopinLogo(),
            const SizedBox(height: 28),
            const Text(
              'Learn, Play & Explore!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: AppColors.darkGreen,
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                'Discover fun games, exciting stories, and playful challenges.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
            ),
            const Spacer(flex: 2),
            const SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(
                strokeWidth: 5,
                color: AppColors.darkGreen,
                backgroundColor: Color(0xFFD8F3DC),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class _PopinLogo extends StatelessWidget {
  const _PopinLogo();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // sparkles around logo
        const Positioned(
          top: -18,
          left: 6,
          child: Text('✨', style: TextStyle(fontSize: 18)),
        ),
        const Positioned(
          top: 6,
          right: -6,
          child: Text('⭐', style: TextStyle(fontSize: 16)),
        ),
        const Positioned(
          bottom: -8,
          left: -10,
          child: Text('🍂', style: TextStyle(fontSize: 16)),
        ),
        const Positioned(
          bottom: 2,
          right: 10,
          child: Text('✨', style: TextStyle(fontSize: 14)),
        ),
        // flower above the i
        const Positioned(
          top: -34,
          right: 52,
          child: Text('🌸', style: TextStyle(fontSize: 40)),
        ),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4CC94F), Color(0xFF157A1E)],
          ).createShader(bounds),
          child: const Text(
            'POPIN',
            style: TextStyle(
              fontSize: 72,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Color(0xFF0D5C14),
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
