import 'package:injectable/injectable.dart';
import 'package:wiremit_take_home/features/dashboard/data/dao/settings_dao.dart';
import 'package:wiremit_take_home/features/dashboard/model/settings_mapper.dart';
import 'package:wiremit_take_home/features/dashboard/model/settings_model.dart';
import 'package:wiremit_take_home/features/dashboard/repository/settings_repository.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsDao _settingsDao;

  SettingsRepositoryImpl(this._settingsDao);

  @override
  Stream<SettingsModel> get settings =>
      _settingsDao.settings.map((SettingsMapper.toModel));

  @override
  Future<void> updateSettings(SettingsModel settings) =>
      _settingsDao.updateSettings(SettingsMapper.toDto(settings));
}
