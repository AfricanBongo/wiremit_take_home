import 'package:equatable/equatable.dart';

class SettingsModel with Equatable{
  final bool cardInWallet;
  final IdentityStatus identityStatus;
  final bool balanceHidden;

  const SettingsModel({
    required this.cardInWallet,
    required this.identityStatus,
    required this.balanceHidden,
  });

  SettingsModel copyWith({
    bool? cardInWallet,
    IdentityStatus? identityStatus,
    bool? balanceHidden,
  }) {
    return SettingsModel(
      cardInWallet: cardInWallet ?? this.cardInWallet,
      identityStatus: identityStatus ?? this.identityStatus,
      balanceHidden: balanceHidden ?? this.balanceHidden,
    );
  }

  @override
  List<Object?> get props => [
    cardInWallet,
    identityStatus,
    balanceHidden,
  ];
}

enum IdentityStatus {
  notStarted,
  inReview,
  verified;

  static IdentityStatus from(String value) {
    switch (value) {
      case 'notStarted':
        return IdentityStatus.notStarted;
      case 'inReview':
        return IdentityStatus.inReview;
      case 'verified':
        return IdentityStatus.verified;
      default:
        throw ArgumentError('Invalid identity status: $value');
    }
  }
}
