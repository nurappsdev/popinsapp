import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/mr_jangles_stories/presentation/mr_jangles_stories_screen.dart';

void main() {
  testWidgets('Mr Jangles level list and puzzle, wrong shows error', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: MrJanglesStoriesScreen(ttsService: TtsService())),
    );
    await tester.pump();
    expect(find.text('Mr Jangles Stories'), findsOneWidget);
    expect(find.text('7-Day Super Streak!  MAX'), findsOneWidget);
    await tester.tap(find.text('Claim'));
    await tester.pumpAndSettle();
    expect(find.text('Tap to hear the sentence!'), findsOneWidget);
    await tester.tap(find.text('Rat'));
    await tester.pump();
    expect(find.textContaining('is not right'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
