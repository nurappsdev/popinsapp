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
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            _PopinLogo(logoWidth: (width * 0.78).clamp(240.0, 360.0)),
            SizedBox(height: height * 0.032),
            Text(
              'Learn, Play & Explore!',
              style: TextStyle(
                fontSize: (width * 0.064).clamp(22.0, 30.0),
                fontWeight: FontWeight.w900,
                color: AppColors.darkGreen,
              ),
            ),
            SizedBox(height: height * 0.014),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.12),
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
            SizedBox(
              width: (width * 0.11).clamp(36.0, 52.0),
              height: (width * 0.11).clamp(36.0, 52.0),
              child: const CircularProgressIndicator(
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
  const _PopinLogo({required this.logoWidth});

  final double logoWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Image.asset(
        'assets/images/popin_logo.png',
        width: logoWidth,
        fit: BoxFit.contain,
      ),
    );
  }
}
