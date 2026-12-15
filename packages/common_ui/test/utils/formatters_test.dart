import 'package:flutter_test/flutter_test.dart';
import 'package:common_ui/utils/formatters.dart';

void main() {
  group('StringFormatter', () {
    test('capitalizes a lowercase word', () {
      expect(StringFormatter.capitalize('visa'), 'Visa');
    });

    test('keeps an already capitalized word unchanged', () {
      expect(StringFormatter.capitalize('Visa'), 'Visa');
    });

    test('capitalizes only the first letter, preserves the rest', () {
      expect(StringFormatter.capitalize('mastercard'), 'Mastercard');
      expect(StringFormatter.capitalize('hELLO'), 'HELLO');
    });

    test('returns empty string for empty input', () {
      expect(StringFormatter.capitalize(''), '');
    });

    test('handles a single character', () {
      expect(StringFormatter.capitalize('v'), 'V');
      expect(StringFormatter.capitalize('V'), 'V');
    });
  });

  group('CurrencyFormatter', () {
    test('formats typical amount with thousands separator', () {
      expect(CurrencyFormatter.format(124050), 'USD 1,240.50');
    });

    test('formats zero', () {
      expect(CurrencyFormatter.format(0), 'USD 0.00');
      expect(CurrencyFormatter.format(0, isNegative: true), 'USD 0.00');
    });

    test('pads cents and handles the one-dollar boundary', () {
      expect(CurrencyFormatter.format(1), 'USD 0.01');
      expect(CurrencyFormatter.format(5), 'USD 0.05');
      expect(CurrencyFormatter.format(10), 'USD 0.10');
      expect(CurrencyFormatter.format(99), 'USD 0.99');
      expect(CurrencyFormatter.format(100), 'USD 1.00');
      expect(CurrencyFormatter.format(101), 'USD 1.01');
      expect(CurrencyFormatter.format(100000), 'USD 1,000.00');
    });

    test('prefixes USD with a negative sign for outgoing amounts', () {
      expect(CurrencyFormatter.format(5, isNegative: true), '-USD 0.05');
      expect(CurrencyFormatter.format(99, isNegative: true), '-USD 0.99');
      expect(
        CurrencyFormatter.format(124050, isNegative: true),
        '-USD 1,240.50',
      );
    });

    test('formats amount under 1000 without comma', () {
      expect(CurrencyFormatter.format(99999), 'USD 999.99');
    });

    test('formats large amount', () {
      expect(CurrencyFormatter.format(123456789), 'USD 1,234,567.89');
    });

    test('throws ArgumentError on formatting negative amount', () {
      expect(() => CurrencyFormatter.format(-5000), throwsArgumentError);
      expect(
        () => CurrencyFormatter.format(-1, isNegative: true),
        throwsArgumentError,
      );
    });
  });

  group('CardFormatter', () {
    group('maskNumber', () {
      test('masks with last 4 digits', () {
        expect(CardFormatter.maskNumber('4417'), '•••• •••• •••• 4417');
        expect(CardFormatter.maskNumber('0001'), '•••• •••• •••• 0001');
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

      test('strips separators and keeps an incomplete final group', () {
        expect(CardFormatter.formatFull('1234-5678-901'), '1234 5678 901');
        expect(CardFormatter.formatFull('123'), '123');
      });

      test('returns empty when there are no digits', () {
        expect(CardFormatter.formatFull(''), '');
        expect(CardFormatter.formatFull('abc -'), '');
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

      test('pads the year and accepts a two-digit year', () {
        expect(CardFormatter.formatExpiry(8, 2000), '08/00');
        expect(CardFormatter.formatExpiry(8, 2009), '08/09');
        expect(CardFormatter.formatExpiry(8, 29), '08/29');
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

    test('returns an error unless the stripped number has 12 digits', () {
      for (final number in ['', '12345', '26377456456', '2637745645678']) {
        expect(
          PhoneFormatter.mask(number),
          'Phone number must have 12 digits: $number',
        );
      }
    });

    test('strips punctuation and preserves leading zeros in the suffix', () {
      expect(PhoneFormatter.mask('+263 (77) 456-0001'), '+263 77 *** 0001');
    });
  });

  group('DateTimeFormatter', () {
    final now = DateTime(2026, 12, 13, 15, 30);

    test('shows Today for same day', () {
      final date = DateTime(2026, 12, 13, 8, 12);
      expect(DateTimeFormatter.toStringFromNow(date, now: now), 'Today, 08:12');
    });

    test('shows Yesterday', () {
      final date = DateTime(2026, 12, 12, 14, 30);
      expect(
        DateTimeFormatter.toStringFromNow(date, now: now),
        'Yesterday, 14:30',
      );
    });

    test('shows date for older entries', () {
      final date = DateTime(2026, 12, 10, 9, 5);
      expect(DateTimeFormatter.toStringFromNow(date, now: now), '10 Dec, 09:05');
    });

    test('pads hour and minute', () {
      final date = DateTime(2026, 11, 5, 3, 7);
      expect(DateTimeFormatter.toStringFromNow(date, now: now), '05 Nov, 03:07');
    });

    test('recognizes yesterday across a year boundary', () {
      expect(
        DateTimeFormatter.toStringFromNow(
          DateTime(2025, 12, 31, 23, 59),
          now: DateTime(2026, 1, 1, 0, 1),
        ),
        'Yesterday, 23:59',
      );
    });

    test('recognizes yesterday across a leap-day boundary', () {
      expect(
        DateTimeFormatter.toStringFromNow(
          DateTime(2024, 2, 29, 12),
          now: DateTime(2024, 3, 1),
        ),
        'Yesterday, 12:00',
      );
    });

    test('uses a date for future entries', () {
      expect(
        DateTimeFormatter.toStringFromNow(DateTime(2026, 12, 14), now: now),
        '14 Dec, 00:00',
      );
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
      expect(NameFormatter.initials(' \t\n '), '');
      expect(NameFormatter.initials('rudo\tmoyo'), 'RM');
    });

    group('firstNameLastNameInitial', () {
      test('keeps the first name and uppercases the last initial', () {
        expect(NameFormatter.firstNameLastNameInitial('Rudo Moyo'), 'Rudo M');
        expect(
          NameFormatter.firstNameLastNameInitial('tariro M sibanda'),
          'tariro S',
        );
      });

      test('returns an uppercase initial for a single name', () {
        expect(NameFormatter.firstNameLastNameInitial('rudo'), 'R');
      });

      test('returns empty for blank names', () {
        expect(NameFormatter.firstNameLastNameInitial(''), '');
        expect(NameFormatter.firstNameLastNameInitial(' \t\n '), '');
      });

      test('normalizes surrounding and repeated whitespace', () {
        expect(
          NameFormatter.firstNameLastNameInitial('  Rudo \t\n Moyo  '),
          'Rudo M',
        );
      });
    });
  });

  group('GreetingFormatter', () {
    test('handles the minute before each greeting transition', () {
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 11, 59)),
        'Good morning',
      );
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 16, 59)),
        'Good afternoon',
      );
      expect(
        GreetingFormatter.greeting(now: DateTime(2026, 12, 13, 23, 59)),
        'Good evening',
      );
    });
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

  group('TimerFormatter', () {
    test('formats full minute', () {
      expect(TimerFormatter.formatSeconds(60), '1:00');
    });

    test('formats zero', () {
      expect(TimerFormatter.formatSeconds(0), '0:00');
    });

    test('pads single-digit seconds', () {
      expect(TimerFormatter.formatSeconds(9), '0:09');
      expect(TimerFormatter.formatSeconds(1), '0:01');
    });

    test('formats double-digit seconds', () {
      expect(TimerFormatter.formatSeconds(45), '0:45');
    });

    test('formats over a minute', () {
      expect(TimerFormatter.formatSeconds(90), '1:30');
      expect(TimerFormatter.formatSeconds(125), '2:05');
    });

    test('clamps negative to 0:00', () {
      expect(TimerFormatter.formatSeconds(-1), '0:00');
      expect(TimerFormatter.formatSeconds(-60), '0:00');
    });
  });
}
