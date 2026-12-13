import 'package:wiremit_take_home/features/dashboard/model/settings_model.dart';

abstract class SettingsRepository {
  Stream<SettingsModel?> get settings;
  Future<void> updateSettings(SettingsModel settings);
}