import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/auth/domain/value_objects/auth_value_objects.dart';

void main() {
  group('Email', () {
    test('validate() rejects empty input', () {
      expect(Email.validate(''), isNotNull);
      expect(Email.validate(null), isNotNull);
    });

    test('validate() rejects malformed addresses', () {
      expect(Email.validate('not-an-email'), isNotNull);
      expect(Email.validate('missing@domain'), isNotNull);
      expect(Email.validate('@nodomain.com'), isNotNull);
    });

    test('validate() accepts a well-formed address', () {
      expect(Email.validate('user@kanflow.dev'), isNull);
    });

    test('factory normalizes case and whitespace', () {
      final email = Email('  User@KanFlow.dev  ');
      expect(email.value, 'user@kanflow.dev');
    });

    test('factory throws ArgumentError for invalid input', () {
      expect(() => Email('bad'), throwsArgumentError);
    });

    test('two emails with the same normalized value are equal', () {
      expect(Email('a@b.com'), Email('A@B.COM'));
    });
  });

  group('Password', () {
    test('validate() rejects empty input', () {
      expect(Password.validate(''), isNotNull);
    });

    test('validate() rejects passwords shorter than 8 characters', () {
      expect(Password.validate('Ab1'), isNotNull);
    });

    test('validate() rejects a password with no letter', () {
      expect(Password.validate('12345678'), isNotNull);
    });

    test('validate() rejects a password with no number', () {
      expect(Password.validate('abcdefgh'), isNotNull);
    });

    test('validate() accepts a password with a letter and a number', () {
      expect(Password.validate('abc12345'), isNull);
    });

    test('validate() treats null as "not yet typed" (no error)', () {
      // Used so a fresh, untouched form field doesn't show an error.
      expect(Password.validate(null), isNull);
    });

    test('factory throws ArgumentError for a weak password', () {
      expect(() => Password('short'), throwsArgumentError);
    });

    test('toString() never leaks the raw value', () {
      final password = Password('abc12345');
      expect(password.toString(), isNot(contains('abc12345')));
    });
  });
}
