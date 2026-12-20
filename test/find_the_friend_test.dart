import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/find_the_friend/data/find_rounds_data.dart';

void main() {
  test('Find the Friend has the 10 sample rounds in order', () {
    expect(findTheFriendRounds.map((r) => r.word).toList(), [
      'DOG',
      'SUN',
      'CAT',
      'COW',
      'HEN',
      'RAT',
      'FOX',
      'OWL',
      'BEE',
      'ANT',
    ]);
  });

  test('each round has exactly one correct option, as in the sample', () {
    const expectedPairs = [
      ['Cat', 'Dog'],
      ['Rat', 'Sun'],
      ['Cat', 'Sun'],
      ['Cow', 'Sun'],
      ['Hen', 'Cow'],
      ['Rat', 'Sun'],
      ['Fox', 'Sun'],
      ['Cow', 'Owl'],
      ['Fox', 'Bee'],
      ['Cow', 'Ant'],
    ];
    for (var i = 0; i < findTheFriendRounds.length; i++) {
      final round = findTheFriendRounds[i];
      expect([round.left.name, round.right.name], expectedPairs[i]);
      expect(
        [round.left, round.right].where(round.isCorrect).length,
        1,
        reason: '${round.word} must have one correct picture',
      );
    }
  });

  test('spelling reads the word letter by letter', () {
    expect(findTheFriendRounds.first.spelling, 'D. O. G');
  });
}
