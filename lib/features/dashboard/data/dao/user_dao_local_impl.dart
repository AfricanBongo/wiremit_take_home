import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:wiremit_take_home/features/dashboard/data/dao/user_dao.dart';
import 'package:wiremit_take_home/features/dashboard/data/dto/user_dto.dart';

@Injectable(as: UserDao)
class UserDaoLocalImpl implements UserDao {
  const UserDaoLocalImpl();

  @override
  Future<UserDto> getUser() async {
    final userJson = await rootBundle.loadString('assets/data/customer_data.json');
    final userJsonMap = jsonDecode(userJson);
    return UserDto.fromJson(userJsonMap);
  }
}