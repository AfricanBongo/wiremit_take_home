import 'package:json_annotation/json_annotation.dart';
import 'package:wiremit_take_home/features/dashboard/data/dto/card_dto.dart';
import 'package:wiremit_take_home/features/dashboard/data/dto/settings_dto.dart';
import 'activity_item_dto.dart';

part 'user_dto.g.dart';

// Do not generate toJson because we do not need it as we are not sending any objects outside of the system
@JsonSerializable(createToJson: false)
class UserDto {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;

  /// The user's balance in cents
  final int balance;
  final CardDto card;
  final List<ActivityItemDto> activity;

  UserDto({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.balance,
    required this.card,
    required this.activity,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
