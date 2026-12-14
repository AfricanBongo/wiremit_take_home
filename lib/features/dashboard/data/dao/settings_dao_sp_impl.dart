import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../dto/settings_dto.dart';
import 'settings_dao.dart';

@LazySingleton(as: SettingsDao)
class SettingsDaoSpImpl implements SettingsDao {
  Future<SharedPreferences> get _preferences async =>
      await SharedPreferences.getInstance();

  final StreamController<SettingsDto?> _updateController = StreamController<SettingsDto?>.broadcast();

  Future<SettingsDto?> _readFromPrefs() async {
    final prefs = await _preferences;
    return SettingsDto(
      cardInWallet: prefs.getBool('cardInWallet') ?? false,
      identityStatus: prefs.getString('identityStatus') ?? 'notStarted',
      balanceHidden: prefs.getBool('balanceHidden') ?? false,
    );
  }

  @override
  Stream<SettingsDto?> get settings async* {
    // Always emit null at first
    yield null;
    // Always emit the current stored value
    yield await _readFromPrefs();
    // Then forward any future updates
    yield* _updateController.stream;
  }

  @override
  Future<void> updateSettings(SettingsDto settings) async {
    final prefs = await _preferences;
    await prefs.setBool('cardInWallet', settings.cardInWallet);
    await prefs.setString('identityStatus', settings.identityStatus);
    await prefs.setBool('balanceHidden', settings.balanceHidden);

    _updateController.add(settings);
  }

  @override
  @disposeMethod
  void dispose() {
    _updateController.close();
  }
}
