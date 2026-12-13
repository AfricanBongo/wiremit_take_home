import 'package:common_ui/utils/formatters.dart';
import 'package:equatable/equatable.dart';

class CardModel with Equatable{
  final String cardNumber;
  final CardType type;
  final String cvv;
  final int expiryMonth;
  final int expiryYear;

  const CardModel({
    required this.cardNumber,
    required this.type,
    required this.cvv,
    required this.expiryMonth,
    required this.expiryYear,
  });

  String get maskedNumber =>
      CardFormatter.maskNumber(cardNumber.substring(cardNumber.length - 4));

  String get fullNumberFormatted =>
      CardFormatter.formatFull(cardNumber);

  String get formattedExpiry =>
      CardFormatter.formatExpiry(expiryMonth, expiryYear);

  String get last4 => cardNumber.substring(cardNumber.length - 4);

  @override
  List<Object?> get props => [
    cardNumber,
    type,
    cvv,
    expiryMonth,
    expiryYear,
  ];
}

enum CardType {
  visa,
  mastercard;

  static CardType from(String value) {
    switch (value) {
      case 'visa':
        return CardType.visa;
      case 'mastercard':
        return CardType.mastercard;
      default:
        throw ArgumentError('Invalid card type: $value');
    }
  }
}
