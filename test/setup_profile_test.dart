import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/setup_profile/data/setup_profile_data.dart';

void main() {
  test('Setup profile has 13 steps with options', () {
    expect(setupProfileSteps.length, 13);
    expect(setupProfileSteps.first.question, 'How old is your child');
    expect(setupProfileSteps.last.options.length, 6);
    for (final step in setupProfileSteps) {
      expect(step.options, isNotEmpty);
    }
  });
}
