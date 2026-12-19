import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/features/auth/domain/auth_validator.dart';

void main() {
  test('Auth validator checks name, email and passwords', () {
    expect(AuthValidator.name(''), isNotNull);
    expect(AuthValidator.name('Jonathon Swift'), isNull);
    expect(AuthValidator.email('not-an-email'), isNotNull);
    expect(AuthValidator.email('jonathon@example.com'), isNull);
    expect(AuthValidator.password('123'), isNotNull);
    expect(AuthValidator.password('123456'), isNull);
    expect(AuthValidator.confirmPassword('123457', '123456'), isNotNull);
    expect(AuthValidator.confirmPassword('123456', '123456'), isNull);
  });
}
