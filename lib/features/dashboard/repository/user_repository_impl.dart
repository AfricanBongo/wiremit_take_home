import 'package:injectable/injectable.dart';
import '../data/dao/user_dao.dart';
import '../model/user_mapper.dart';
import '../model/user_model.dart';

import 'user_repository.dart';

@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final UserDao _userDao;
  UserRepositoryImpl(this._userDao);

  @override
  Future<UserModel> getUser() {
    return Future.delayed(Duration(seconds: 5), () async {
      final dto = await _userDao.getUser();
      final model = UserMapper.toModel(dto);
      return model;
    });
  }
}