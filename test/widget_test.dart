import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/tap_the_sound/data/letter_data.dart';

void main() {
  test('Tap the Sound has A-J letters', () {
    expect(tapTheSoundLetters.length, 10);
    expect(tapTheSoundLetters.first.letter, 'A');
    expect(tapTheSoundLetters.last.letter, 'J');
  });
}
