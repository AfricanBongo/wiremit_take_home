import 'package:intl/intl.dart';

class StringFormatter {
  /// Capitalizes the first letter of a string: `visa` → `Visa`
  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }
}

class CurrencyFormatter {
  /// Formats an integer as `USD 1,240.50` or `-USD 1,240.50`.
  /// [amount] - The amount in cents
  static String format(int amount, {bool isNegative = false}) {
    if (amount < 0) {
      throw ArgumentError('Amount cannot be negative: $amount');
    }

    if (amount == 0) {
      return 'USD 0.00';
    }

    final prefix = isNegative ? '-USD' : 'USD';
    if (amount < 100) {
      final cents = amount.toString().padLeft(2, '0');
      return '$prefix 0.$cents';
    }

    final whole = amount.toString().substring(0, amount.toString().length - 2);
    final cents = amount.toString().substring(amount.toString().length - 2);

    // Add thousands separators
    final buffer = StringBuffer();
    for (var i = 0; i < whole.length; i++) {
      if (i > 0 && (whole.length - i) % 3 == 0) buffer.write(',');
      buffer.write(whole[i]);
    }

    return '$prefix $buffer.$cents';
  }
}

class CardFormatter {
  /// Returns `•••• •••• •••• 4417`
  static String maskNumber(String last4) => '•••• •••• •••• $last4';

  /// Returns full number grouped: `1234 5678 9012 4417`
  static String formatFull(String number) {
    final digits = number.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  /// Returns `08/29`
  static String formatExpiry(int month, int year) {
    final m = month.toString().padLeft(2, '0');
    final y = (year % 100).toString().padLeft(2, '0');
    return '$m/$y';
  }
}

class PhoneFormatter {
  /// Masks a phone number keeping first 4 and last 4: `+263 77 *** 4567`
  /// In the case we are only supporting Zimbabwean numbers according to the practical test
  static String mask(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 12) return 'Phone number must have 12 digits: $phone';
    final countryCode = digits.substring(0, 3);
    final firstDigits = digits.substring(3, 5);
    final suffix = digits.substring(digits.length - 4);

    // Add spaces in between to get `+263 77 *** 4567`
    final buffer = StringBuffer();
    buffer.write('+$countryCode ');
    buffer.write('$firstDigits ');
    buffer.write('*** ');
    buffer.write(suffix);
    return buffer.toString();
  }
}

class DateTimeFormatter {
  /// Returns `Today, 08:12` or `Yesterday, 14:30` or `12 Dec, 08:12`
  static String toStringFromNow(DateTime date, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final d = DateTime(date.year, date.month, date.day);
    final t = DateTime(today.year, today.month, today.day);
    final time = DateFormat('HH:mm').format(date);

    if (d == t) return 'Today, $time';
    if (d == t.subtract(const Duration(days: 1))) return 'Yesterday, $time';
    return DateFormat('dd MMM, HH:mm').format(date);
  }
}

class NameFormatter {
  /// Returns initials from a full name: `Rudo Moyo` → `RM`
  static String initials(String fullName) {
    final parts = _stripIntoParts(fullName);
    if (parts.isEmpty || parts.first.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  static String firstNameLastNameInitial(String fullName) {
    final parts = _stripIntoParts(fullName);
    if (parts.isEmpty || parts.first.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts.first} ${parts.last[0].toUpperCase()}';
  }

  static List<String> _stripIntoParts(String value) =>
      value.trim().split(RegExp(r'\s+'));
}

class GreetingFormatter {
  /// Returns a time-of-day greeting.
  static String greeting({DateTime? now}) {
    final hour = (now ?? DateTime.now()).hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

class TimerFormatter {
  /// Formats seconds as `m:ss`: `60` → `1:00`, `9` → `0:09`, `0` → `0:00`
  static String formatSeconds(int seconds) {
    if (seconds < 0) return '0:00';
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}
