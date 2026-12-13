import 'package:flutter_test/flutter_test.dart';
import '../../lib/utils/validators.dart';

void main() {
  group('OtpValidator', () {
    group('validate', () {
      test('returns null for valid 6-digit code', () {
        expect(OtpValidator.validate('123456'), isNull);
      });

      test('returns error for code shorter than 6 digits', () {
        expect(OtpValidator.validate('12345'), isNotNull);
      });

      test('returns error for code longer than 6 digits', () {
        expect(OtpValidator.validate('1234567'), isNotNull);
      });

      test('returns error for non-numeric code', () {
        expect(OtpValidator.validate('12345a'), 'Code must be numeric');
      });

      test('returns error for empty string', () {
        expect(OtpValidator.validate(''), isNotNull);
      });

      test('returns failure message for code 000000', () {
        expect(OtpValidator.validate('000000'), contains('failed'));
      });

      test('accepts 000001', () {
        expect(OtpValidator.validate('000001'), isNull);
      });

      test('accepts 999999', () {
        expect(OtpValidator.validate('999999'), isNull);
      });
    });

    group('isBlocked', () {
      test('not blocked at 0 attempts', () {
        expect(OtpValidator.isBlocked(0), isFalse);
      });

      test('not blocked at 2 attempts', () {
        expect(OtpValidator.isBlocked(2), isFalse);
      });

      test('blocked at 3 attempts', () {
        expect(OtpValidator.isBlocked(3), isTrue);
      });

      test('blocked above 3 attempts', () {
        expect(OtpValidator.isBlocked(5), isTrue);
      });
    });
  });

  group('FileValidator', () {
    test('accepts valid JPG under 5 MB', () {
      expect(
        FileValidator.validate(fileName: 'photo.jpg', sizeInBytes: 1024 * 1024),
        isNull,
      );
    });

    test('accepts valid JPEG', () {
      expect(
        FileValidator.validate(fileName: 'photo.jpeg', sizeInBytes: 100),
        isNull,
      );
    });

    test('accepts valid PNG', () {
      expect(
        FileValidator.validate(fileName: 'doc.png', sizeInBytes: 100),
        isNull,
      );
    });

    test('accepts valid PDF', () {
      expect(
        FileValidator.validate(fileName: 'id.pdf', sizeInBytes: 100),
        isNull,
      );
    });

    test('accepts file at exactly 5 MB', () {
      expect(
        FileValidator.validate(fileName: 'photo.jpg', sizeInBytes: 5 * 1024 * 1024),
        isNull,
      );
    });

    test('returns error for file over 5 MB', () {
      final result = FileValidator.validate(
        fileName: 'photo.jpg',
        sizeInBytes: 5 * 1024 * 1024 + 1,
      );
      expect(result, contains('5 MB'));
    });

    test('returns error for unsupported extension', () {
      final result = FileValidator.validate(
        fileName: 'doc.gif',
        sizeInBytes: 100,
      );
      expect(result, isNotNull);
    });

    test('returns error for HEIC format', () {
      expect(
        FileValidator.validate(fileName: 'photo.heic', sizeInBytes: 100),
        isNotNull,
      );
    });

    test('is case-insensitive on extension', () {
      expect(
        FileValidator.validate(fileName: 'photo.PNG', sizeInBytes: 100),
        isNull,
      );
    });

    test('checks extension before size', () {
      final result = FileValidator.validate(
        fileName: 'photo.gif',
        sizeInBytes: 10 * 1024 * 1024,
      );
      expect(result, contains('Allowed types'));
    });
  });
}
