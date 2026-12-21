import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'core/services/tts_service.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/presentation/splash_screen.dart';

class MainApp extends StatelessWidget {
  const MainApp({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Popin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: SplashScreen(ttsService: ttsService),
      builder: (context, child) => LandscapeFrame(child: child!),
    );
  }
}

/// Responsive rotate fix: the design is portrait. When the phone is
/// rotated to landscape, keep the design at a portrait width in the
/// center (with MediaQuery reporting that width, so every screen's
/// MediaQuery width/height sizing stays correct) instead of
/// stretching and overflowing.
class LandscapeFrame extends StatelessWidget {
  const LandscapeFrame({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    if (size.width <= size.height) return child;
    final contentWidth = math.min(
      size.width,
      (size.height * 0.9).clamp(390.0, 480.0),
    );
    return ColoredBox(
      color: const Color(0xFFDFF7E8),
      child: Center(
        child: SizedBox(
          width: contentWidth,
          height: size.height,
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(size: Size(contentWidth, size.height)),
            child: child,
          ),
        ),
      ),
    );
  }
}
