import '../dto/user_dto.dart';

abstract class UserDao {
  Future<UserDto> getUser();
}