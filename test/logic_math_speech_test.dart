import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/logic_math_speech/data/logic_games_data.dart';
import 'package:popinsapp/features/logic_math_speech/presentation/logic_math_speech_screen.dart';

void main() {
  test('Logic games are the sample cards plus Word Bubble Pop in order', () {
    expect(logicGames.map((g) => g.name).toList(), [
      'ZIPPY',
      'YOYO',
      'Gillie',
      'Mr. Jangles',
      'The Popins',
      'Word Bubble Pop',
      'SkipinRoo',
    ]);
  });

  testWidgets('Logic screen shows search and cards, search filters', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: LogicMathSpeechScreen(ttsService: TtsService())),
    );
    await tester.pump();

    expect(find.text('Logic, Math & Speech'), findsOneWidget);
    expect(find.text('ZIPPY'), findsOneWidget);
    expect(find.text('YOYO'), findsOneWidget);
    expect(find.text('Gillie'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'gillie');
    await tester.pump();
    expect(find.text('Gillie'), findsOneWidget);
    expect(find.text('ZIPPY'), findsNothing);
  });
}
