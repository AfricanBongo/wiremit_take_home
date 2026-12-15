import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../anim/common_anim.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../buttons/common_primary_button.dart';

class CommonIncorrectPinDialog extends StatelessWidget {
  final String walletName;
  final VoidCallback onDismiss;

  const CommonIncorrectPinDialog({
    super.key,
    required this.walletName,
    required this.onDismiss,
  });

  static Future<void> show(
    BuildContext context, {
    required String walletName,
    required VoidCallback onDismiss,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => CommonIncorrectPinDialog(
        walletName: walletName,
        onDismiss: onDismiss,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        alignment: Alignment.bottomCenter,
        insetPadding: EdgeInsets.all(CommonDimens.s6),
        shape: RoundedRectangleBorder(borderRadius: CommonDimens.r3),
        backgroundColor: context.theme.colors.background,
        insetAnimationDuration: CommonAnim.defaultDuration,
        insetAnimationCurve: CommonAnim.defaultCurve,
        child: Padding(
          padding: EdgeInsets.all(CommonDimens.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/illustrations/incorrect-pin.svg',
                package: 'common_ui',
                height: 100,
              ),
              SizedBox(height: CommonDimens.s4),
              Text(
                'Too many attempts',
                style: context.theme.textStyles.title,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: CommonDimens.s2),
              Text(
                'You entered the wrong PIN 3 times. Your card wasn\'t added to $walletName.',
                style: context.theme.textStyles.body1.copyWith(
                  color: context.theme.colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: CommonDimens.s6),
              SizedBox(
                width: double.infinity,
                child: CommonPrimaryButton(
                  text: 'Done',
                  onPressed: onDismiss,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
