import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/home/presentation/home_screen.dart';
import 'package:popinsapp/features/repeat_after_me/presentation/repeat_after_me_screen.dart';
import 'package:popinsapp/main_app.dart';

void main() {
  final screens = <String, Widget Function(TtsService)>{
    'home': (t) => HomeScreen(ttsService: t),
    'repeat': (t) => RepeatAfterMeScreen(ttsService: t),
  };
  for (final entry in screens.entries) {
    testWidgets('landscape ${entry.key} no overflow', (tester) async {
      tester.view.physicalSize = const Size(1600, 720);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => LandscapeFrame(child: child!),
          home: entry.value(TtsService()),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: entry.key);
    });
  }
}
