import 'package:json_annotation/json_annotation.dart';

part 'activity_item_dto.g.dart';

// Do not generate toJson because we do not need it as we are not sending any objects outside of the system
@JsonSerializable(createToJson: false)
class ActivityItemDto {
  final String transactionId;
  final String firstName;
  final String lastName;

  /// The transaction amount in cents
  final int amount;

  final String transactionType;
  final String status;
  @JsonKey(name: 'timestamp')
  final DateTime time;

  ActivityItemDto({
    required this.transactionId,
    required this.firstName,
    required this.lastName,
    required this.amount,
    required this.transactionType,
    required this.status,
    required this.time,
  });

  factory ActivityItemDto.fromJson(Map<String, dynamic> json) {
    return _$ActivityItemDtoFromJson(json);
  }
}
