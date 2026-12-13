class SettingsDto {
  final bool cardInWallet;
  final String identityStatus;
  final bool balanceHidden;

  SettingsDto({
    required this.cardInWallet,
    required this.identityStatus,
    required this.balanceHidden,
  });
}