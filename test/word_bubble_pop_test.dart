import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/word_bubble_pop/presentation/word_bubble_pop_screen.dart';

void main() {
  testWidgets('Word Bubble Pop shows bubbles and bottom card, no overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: WordBubblePopScreen(ttsService: TtsService())),
    );
    await tester.pump();
    expect(find.text('YAY! POP! 🎉'), findsOneWidget);
    expect(find.textContaining('Say Cat!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
