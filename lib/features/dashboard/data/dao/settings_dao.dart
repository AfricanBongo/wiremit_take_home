import '../dto/settings_dto.dart';

abstract class SettingsDao {
  /// Returns a stream of [SettingsDto] that emits the current settings and any subsequent updates.
  Stream<SettingsDto?> get settings;
  Future<void> updateSettings(SettingsDto settings);

  /// Use this method to close any resources
  void dispose();
}