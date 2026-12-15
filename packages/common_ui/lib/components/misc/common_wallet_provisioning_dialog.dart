import 'package:common_ui/anim/common_anim.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../buttons/common_primary_button.dart';

class CommonWalletProvisioningDialog extends StatelessWidget {
  final Widget _content;
  final bool _dismissible;

  const CommonWalletProvisioningDialog._({
    required this._content,
    required this._dismissible,
  });

  factory CommonWalletProvisioningDialog.loading({
    required String walletName,
  }) {
    return CommonWalletProvisioningDialog._(
      dismissible: false,
      content: _LoadingContent(walletName: walletName),
    );
  }

  factory CommonWalletProvisioningDialog.success({
    required String cardName,
    required String last4,
    required String walletName,
    required VoidCallback onDone,
  }) {
    return CommonWalletProvisioningDialog._(
      dismissible: false,
      content: _ResultContent(
        illustration: 'assets/illustrations/add-to-wallet-success.svg',
        title: 'Card added',
        description:
            'Your $cardName ending in $last4 was added to $walletName.',
        buttonText: 'Done',
        onPressed: onDone,
      ),
    );
  }

  factory CommonWalletProvisioningDialog.failure({
    required String last4,
    required String walletName,
    required VoidCallback onRetry,
  }) {
    return CommonWalletProvisioningDialog._(
      dismissible: false,
      content: _ResultContent(
        illustration: 'assets/illustrations/add-to-wallet-failure.svg',
        title: 'Couldn\'t add card',
        description:
            'Something went wrong and your card ending in $last4 wasn\'t added to $walletName.',
        buttonText: 'Try again',
        onPressed: onRetry,
      ),
    );
  }

  static Future<void> show(
    BuildContext context, {
    required CommonWalletProvisioningDialog dialog,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: dialog._dismissible,
      builder: (_) => dialog,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _dismissible,
      child: Dialog(
        alignment: Alignment.bottomCenter,
        insetPadding: EdgeInsets.all(CommonDimens.s6),
        shape: RoundedRectangleBorder(borderRadius: CommonDimens.r3),
        backgroundColor: context.theme.colors.background,
        insetAnimationDuration: CommonAnim.defaultDuration,
        insetAnimationCurve: CommonAnim.defaultCurve,
        child: Padding(
          padding: EdgeInsets.all(CommonDimens.s6),
          child: _content,
        ),
      ),
    );
  }
}

class _LoadingContent extends StatelessWidget {
  final String walletName;

  const _LoadingContent({required this.walletName});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: CommonDimens.s4),
        SizedBox(
          width: 48,
          height: 48,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: context.theme.colors.primary,
          ),
        ),
        SizedBox(height: CommonDimens.s6),
        Text(
          'Adding card to $walletName',
          style: context.theme.textStyles.heading,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: CommonDimens.s2),
        Text(
          'This may take a moment.',
          style: context.theme.textStyles.body1.copyWith(
            color: context.theme.colors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: CommonDimens.s4),
      ],
    );
  }
}

class _ResultContent extends StatelessWidget {
  final String illustration;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onPressed;

  const _ResultContent({
    required this.illustration,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          illustration,
          package: 'common_ui',
          height: 100,
        ),
        SizedBox(height: CommonDimens.s4),
        Text(
          title,
          style: context.theme.textStyles.title,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: CommonDimens.s2),
        Text(
          description,
          style: context.theme.textStyles.body1.copyWith(
            color: context.theme.colors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: CommonDimens.s6),
        SizedBox(
          width: double.infinity,
          child: CommonPrimaryButton(
            text: buttonText,
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
