import 'package:common_ui/utils/formatters.dart';
import 'package:equatable/equatable.dart';
import 'card_model.dart';
import 'activity_item_model.dart';

class UserModel with Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final int balance;
  final CardModel card;
  final List<ActivityItemModel> activity;

  const UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.balance,
    required this.card,
    required this.activity,
  });

  String get fullName => '$firstName $lastName';

  String get initials => NameFormatter.initials(fullName);

  String get formattedBalance => CurrencyFormatter.format(balance);

  String get maskedPhone => PhoneFormatter.mask(phone);

  String get greeting => GreetingFormatter.greeting();

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    phone,
    balance,
    card,
    activity,
  ];
}
