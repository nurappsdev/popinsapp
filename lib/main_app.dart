import 'package:flutter/material.dart';

import 'core/services/tts_service.dart';
import 'core/theme/app_theme.dart';
import 'features/tap_the_sound/presentation/tap_the_sound_screen.dart';

class MainApp extends StatelessWidget {
  const MainApp({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Popin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: TapTheSoundScreen(ttsService: ttsService),
    );
  }
}
