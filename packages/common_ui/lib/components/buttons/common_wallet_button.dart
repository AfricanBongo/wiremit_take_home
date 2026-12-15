import 'dart:io';

import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

const String _appleAsset =
    'assets/wallet/US-UK_Add_to_Apple_Wallet_RGB_101421.png';
const String _googleAsset =
    'assets/wallet/enZA_add_to_google_wallet_wallet-button.svg';

class CommonWalletButton extends StatelessWidget {
  final VoidCallback? onPressed;

  /// Non-native connected implementation of the Apple Wallet and Google Wallet buttons.
  const CommonWalletButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      // Using image as the svg asset has issues with rendering
      return Image.asset(
        _appleAsset,
        package: 'common_ui',
        height: 52,
        fit: BoxFit.contain,
      );
    }

    return GestureDetector(
      onTap: onPressed,
      child: Platform.isIOS
          ? Image.asset(
              _appleAsset,
              package: 'common_ui',
              height: 52,
              fit: BoxFit.contain,
            )
          : SvgPicture.asset(
              _googleAsset,
              package: 'common_ui',
              height: 52,
              fit: BoxFit.contain,
            ),
    );
  }
}
