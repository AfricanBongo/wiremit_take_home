import 'package:flutter_test/flutter_test.dart';
import '../../lib/utils/validators.dart';

void main() {
  group('OtpValidator', () {
    group('validate', () {
      test('returns null for valid 6-digit code', () {
        expect(OtpValidator.validate('123456'), isNull);
      });

      test('throws InvalidOtpException for code shorter than 6 digits', () {
        expect(
          () => OtpValidator.validate('12345'),
          throwsA(isA<InvalidOtpException>()),
        );
      });

      test('throws InvalidOtpException for code longer than 6 digits', () {
        expect(
          () => OtpValidator.validate('1234567'),
          throwsA(isA<InvalidOtpException>()),
        );
      });

      test('throws InvalidOtpException for non-numeric code', () {
        expect(
          () => OtpValidator.validate('12345a'),
          throwsA(isA<InvalidOtpException>()),
        );
      });

      test('throws InvalidOtpException for empty string', () {
        expect(
          () => OtpValidator.validate(''),
          throwsA(isA<InvalidOtpException>()),
        );
      });

      test('throws OtpFailureException for failure code 000000', () {
        expect(
          () => OtpValidator.validate('000000'),
          throwsA(isA<OtpFailureException>()),
        );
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

    test('throws InvalidFileException for file over 5 MB', () {
      expect(
        () => FileValidator.validate(
          fileName: 'photo.jpg',
          sizeInBytes: 5 * 1024 * 1024 + 1,
        ),
        throwsA(isA<InvalidFileException>()),
      );
    });

    test('throws InvalidFileException for unsupported extension', () {
      expect(
        () => FileValidator.validate(fileName: 'doc.gif', sizeInBytes: 100),
        throwsA(isA<InvalidFileException>()),
      );
    });

    test('throws InvalidFileException for HEIC format', () {
      expect(
        () => FileValidator.validate(fileName: 'photo.heic', sizeInBytes: 100),
        throwsA(isA<InvalidFileException>()),
      );
    });

    test('is case-insensitive on extension', () {
      expect(
        FileValidator.validate(fileName: 'photo.PNG', sizeInBytes: 100),
        isNull,
      );
    });

    test('throws for extension before checking size', () {
      expect(
        () => FileValidator.validate(
          fileName: 'photo.gif',
          sizeInBytes: 10 * 1024 * 1024,
        ),
        throwsA(isA<InvalidFileException>()),
      );
    });
  });
}
