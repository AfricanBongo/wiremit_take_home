import 'package:flutter_test/flutter_test.dart';
import 'package:common_ui/utils/formatters.dart';

void main() {
  group('CurrencyFormatter', () {
    test('formats typical amount with thousands separator', () {
      expect(CurrencyFormatter.format(124050), 'USD 1,240.50');
    });

    test('formats zero', () {
      expect(CurrencyFormatter.format(0), 'USD 0.00');
    });

    test('formats amount under 1000 without comma', () {
      expect(CurrencyFormatter.format(99999), 'USD 999.99');
    });

    test('formats large amount', () {
      expect(CurrencyFormatter.format(123456789), 'USD 1,234,567.89');
    });

    test('throws ArgumentError on formatting negative amount', () {
      expect(() => CurrencyFormatter.format(-5000), throwsArgumentError);
    });
  });

  group('CardFormatter', () {
    group('maskNumber', () {
      test('masks with last 4 digits', () {
        expect(CardFormatter.maskNumber('4417'), '•••• •••• •••• 4417');
      });
    });

    group('formatFull', () {
      test('groups 16 digits into fours', () {
        expect(
          CardFormatter.formatFull('4111111111114417'),
          '4111 1111 1111 4417',
        );
      });

      test('handles input with spaces', () {
        expect(
          CardFormatter.formatFull('4111 1111 1111 4417'),
          '4111 1111 1111 4417',
        );
      });

      test('handles shorter number', () {
        expect(CardFormatter.formatFull('12345678'), '1234 5678');
      });
    });

    group('formatExpiry', () {
      test('formats month and year', () {
        expect(CardFormatter.formatExpiry(8, 2029), '08/29');
      });

      test('pads single-digit month', () {
        expect(CardFormatter.formatExpiry(1, 2030), '01/30');
      });

      test('handles double-digit month', () {
        expect(CardFormatter.formatExpiry(12, 2025), '12/25');
      });
    });
  });

  group('PhoneFormatter', () {
    test('masks standard number', () {
      expect(PhoneFormatter.mask('+263774564567'), '+263 77 *** 4567');
    });

    test('handles number with spaces', () {
      expect(PhoneFormatter.mask('+263 77 456 4567'), '+263 77 *** 4567');
    });

    test('throws PhoneException if number is too short', () {
      final number = '12345';
      expect(() => PhoneFormatter.mask(number), throwsA(isA<PhoneException>()));
    });

    test('throws exceptions if number is too long', () {
      expect(
        () => PhoneFormatter.mask('1829318293892232'),
        throwsA(isA<PhoneException>()),
      );
    });
  });

  group('DateTimeFormatter', () {
    final now = DateTime(2026, 12, 13, 15, 30);

    test('shows Today for same day', () {
      final date = DateTime(2026, 12, 13, 8, 12);
      expect(DateTimeFormatter.formatActivity(date, now: now), 'Today, 08:12');
    });

    test('shows Yesterday', () {
      final date = DateTime(2026, 12, 12, 14, 30);
      expect(
        DateTimeFormatter.formatActivity(date, now: now),
        'Yesterday, 14:30',
      );
    });

    test('shows date for older entries', () {
      final date = DateTime(2026, 12, 10, 9, 5);
      expect(DateTimeFormatter.formatActivity(date, now: now), '10 Dec, 09:05');
    });

    test('pads hour and minute', () {
      final date = DateTime(2026, 11, 5, 3, 7);
      expect(DateTimeFormatter.formatActivity(date, now: now), '05 Nov, 03:07');
    });
  });

  group('NameFormatter', () {
    test('returns initials for two-word name', () {
      expect(NameFormatter.initials('Rudo Moyo'), 'RM');
    });

    test('returns initials for three-word name (first + last)', () {
      expect(NameFormatter.initials('Tariro M Sibanda'), 'TS');
    });

    test('returns single initial for one name', () {
      expect(NameFormatter.initials('Rudo'), 'R');
    });

    test('returns empty for empty string', () {
      expect(NameFormatter.initials(''), '');
    });

    test('handles extra whitespace', () {
      expect(NameFormatter.initials('  Rudo   Moyo  '), 'RM');
    });
  });

  group('GreetingFormatter', () {
    test('returns Good morning before noon', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 8, 0)),
        'Good morning',
      );
    });

    test('returns Good afternoon from noon to 5pm', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 14, 0)),
        'Good afternoon',
      );
    });

    test('returns Good evening from 5pm', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 19, 0)),
        'Good evening',
      );
    });

    test('returns Good morning at midnight', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 0, 0)),
        'Good morning',
      );
    });

    test('returns Good afternoon at exactly noon', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 12, 0)),
        'Good afternoon',
      );
    });

    test('returns Good evening at exactly 5pm', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 17, 0)),
        'Good evening',
      );
    });
  });
}
