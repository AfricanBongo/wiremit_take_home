import 'package:wiremit_take_home/features/dashboard/data/dto/user_dto.dart';
import 'package:wiremit_take_home/features/dashboard/model/activity_item_model.dart';

import '../data/dto/activity_item_dto.dart';
import '../data/dto/card_dto.dart';
import 'card_model.dart';
import 'user_model.dart';

final class UserMapper {
  UserMapper._();

  static UserModel toModel(UserDto dto) {
    final cardModel = _toCardModel(dto.card);
    final activityModel = dto.activity.map(_toActivityItemModel).toList();
    return UserModel(
      id: dto.id,
      firstName: dto.firstName,
      lastName: dto.lastName,
      phone: dto.phone,
      balance: dto.balance,
      card: cardModel,
      activity: activityModel,
    );
  }

  static CardModel _toCardModel(CardDto dto) {
    return CardModel(
      cardNumber: dto.cardNumber,
      type: CardType.from(dto.type),
      cvv: dto.cvv,
      expiryMonth: dto.expiryMonth,
      expiryYear: dto.expiryYear,
    );
  }

  static ActivityItemModel _toActivityItemModel(ActivityItemDto dto) {
    return ActivityItemModel(
      transactionId: dto.transactionId,
      firstName: dto.firstName,
      lastName: dto.lastName,
      amount: dto.amount,
      transactionType: TransactionType.from(dto.transactionType),
      status: TransactionStatus.from(dto.status),
      time: dto.time,
    );
  }
}
