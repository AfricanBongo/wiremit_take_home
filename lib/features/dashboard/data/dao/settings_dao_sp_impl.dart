import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../dto/settings_dto.dart';
import 'settings_dao.dart';

@Injectable(as: SettingsDao)
class SettingsDaoSpImpl implements SettingsDao {
  Future<SharedPreferences> get _preferences async =>
      await SharedPreferences.getInstance();

  final StreamController<SettingsDto> _settingsController = StreamController<SettingsDto>();

  @override
  Stream<SettingsDto> get settings => _settingsController.stream;

  /// Implementation of the Settings Dao that uses Shared Preferences to persist information on device
  SettingsDaoSpImpl() {
    _preferences.then((prefs) {
      final cardInWallet = prefs.getBool('cardInWallet') ?? false;
      final identityStatus = prefs.getString('identityStatus') ?? 'unverified';
      final balanceHidden = prefs.getBool('balanceHidden') ?? false;

      final event = SettingsDto(
        cardInWallet: cardInWallet,
        identityStatus: identityStatus,
        balanceHidden: balanceHidden,
      );

      _settingsController.add(event);
    });
  }

  @override
  Future<void> updateSettings(SettingsDto settings) async {
    final prefs = await _preferences;
    await prefs.setBool('cardInWallet', settings.cardInWallet);
    await prefs.setString('identityStatus', settings.identityStatus);
    await prefs.setBool('balanceHidden', settings.balanceHidden);

    // Push event to stream to update settings
    _settingsController.add(settings);
  }
}