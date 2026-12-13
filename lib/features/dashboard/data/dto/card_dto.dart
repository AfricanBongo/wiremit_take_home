import 'package:json_annotation/json_annotation.dart';
part 'card_dto.g.dart';

// Do not generate toJson because we do not need it as we are not sending any objects outside of the system
@JsonSerializable(createToJson: false)
class CardDto {
  final String cardNumber;
  final String type;
  final String cvv;
  final int expiryMonth;
  final int expiryYear;

  CardDto({
    required this.cardNumber,
    required this.type,
    required this.cvv,
    required this.expiryMonth,
    required this.expiryYear,
  });

  factory CardDto.fromJson(Map<String, dynamic> json) =>
      _$CardDtoFromJson(json);
}