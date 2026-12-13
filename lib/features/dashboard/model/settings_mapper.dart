import 'package:wiremit_take_home/features/dashboard/data/dto/settings_dto.dart';

import 'settings_model.dart';

final class SettingsMapper {
  SettingsMapper._();

  static SettingsModel toModel(SettingsDto dto) {
    return SettingsModel(
      cardInWallet: dto.cardInWallet,
      identityStatus: IdentityStatus.from(dto.identityStatus),
      balanceHidden: dto.balanceHidden,
    );
  }

  static SettingsDto toDto(SettingsModel model) {
    return SettingsDto(
      cardInWallet: model.cardInWallet,
      identityStatus: model.identityStatus.name,
      balanceHidden: model.balanceHidden,
    );
  }
}
