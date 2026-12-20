import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/home/presentation/home_screen.dart';
import 'package:popinsapp/features/tap_the_sound/presentation/tap_the_sound_screen.dart';

void main() {
  testWidgets('Home shows sample sections and game cards', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(ttsService: TtsService())),
    );
    await tester.pump();

    expect(find.text("Leo's Play"), findsOneWidget);
    expect(find.text('Welcome back, Leo! 👋'), findsOneWidget);
    expect(find.text('Logic, Math & Speech'), findsOneWidget);
    expect(find.text('ZIPPY'), findsOneWidget);
    expect(find.text('YOYO'), findsOneWidget);
    expect(find.text('Books'), findsOneWidget);
  });

  testWidgets('YOYO card opens Tap the Sound, ZIPPY opens Find the Friend', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(ttsService: TtsService())),
    );
    await tester.pump();

    await tester.tap(find.text('YOYO'));
    await tester.pumpAndSettle();
    expect(find.byType(TapTheSoundScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(TapTheSoundScreen))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('ZIPPY'));
    await tester.pumpAndSettle();
    expect(find.text('LISTEN & FIND •'), findsOneWidget);
  });
}
