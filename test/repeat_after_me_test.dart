import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/repeat_after_me/data/repeat_words_data.dart';
import 'package:popinsapp/features/repeat_after_me/presentation/repeat_after_me_screen.dart';
import 'package:popinsapp/main_app.dart';

void main() {
  test('Repeat After Me words and speech matching', () {
    expect(repeatAfterMeWords.map((w) => w.word).toList(), [
      'CAT',
      'DOG',
      'RAT',
      'SUN',
      'COW',
      'FOX',
      'OWL',
      'BEE',
      'HEN',
      'ANT',
    ]);
    final cat = repeatAfterMeWords.first;
    expect(cat.dottedSpelling, 'C • A • T');
    expect(cat.phonics, '"C-c-cat!"');
    expect(cat.spokenSpelling, 'C. A. T. Cat!');
    expect(cat.matchesSpeech('cat'), isTrue);
    expect(cat.matchesSpeech('Cat!'), isTrue);
    expect(cat.matchesSpeech('c a t'), isTrue);
    expect(cat.matchesSpeech('dog'), isFalse);
    expect(cat.matchesSpeech(''), isFalse);
  });

  testWidgets('Repeat After Me intro opens CAT word screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: RepeatAfterMeScreen(ttsService: TtsService())),
    );
    await tester.pump();
    expect(find.text("Let's Play"), findsOneWidget);
    await tester.tap(find.text("Let's Play"));
    await tester.pump();
    expect(find.textContaining('WORD 1 OF 10'), findsOneWidget);
    expect(find.textContaining('Say & Practice CAT!'), findsOneWidget);
    expect(find.text('TAP TO SAY'), findsOneWidget);
  });

  testWidgets('landscape rotate shows design without overflow', (tester) async {
    tester.view.physicalSize = const Size(1600, 720);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MainApp(ttsService: TtsService()));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
