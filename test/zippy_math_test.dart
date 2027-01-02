import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/zippy_math/presentation/zippy_math_screen.dart';

void main() {
  test('Zippy Math levels have correct option available', () {
    expect(zippyLevels.length, 6);
    for (final level in zippyLevels) {
      for (final q in level) {
        expect(
          q.options,
          contains(q.answer),
          reason: '${q.terms} ${q.op} = ${q.answer}',
        );
      }
    }
    expect(zippyLevels[0].first.answer, 2);
    expect(zippyLevels[4].length, 2);
  });
}
