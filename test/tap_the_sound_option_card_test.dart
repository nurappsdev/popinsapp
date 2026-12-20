import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/tap_the_sound/domain/letter_item.dart';
import 'package:popinsapp/features/tap_the_sound/presentation/widgets/option_card.dart';

Widget _card({required bool showLabel}) {
  return MaterialApp(
    home: Scaffold(
      body: Row(
        children: [
          OptionCard(
            option: const LetterOption(name: 'Banana', emoji: '🍌'),
            state: OptionState.idle,
            onTap: () {},
            highlightColor: Colors.blue,
            showLabel: showLabel,
          ),
        ],
      ),
    ),
  );
}

Finder _label(String name) => find.byWidgetPredicate(
  (widget) => widget is RichText && widget.text.toPlainText() == name,
);

void main() {
  testWidgets('name label is hidden while guessing, picture only', (
    tester,
  ) async {
    await tester.pumpWidget(_card(showLabel: false));
    expect(find.text('🍌'), findsOneWidget);
    expect(_label('Banana'), findsNothing);
  });

  testWidgets('name label shows after correct tap reveals it', (tester) async {
    await tester.pumpWidget(_card(showLabel: true));
    await tester.pumpAndSettle();
    expect(_label('Banana'), findsOneWidget);
  });
}
