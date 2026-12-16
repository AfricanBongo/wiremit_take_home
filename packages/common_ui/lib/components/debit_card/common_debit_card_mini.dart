import 'package:common_ui/common_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class CommonDebitCardMini extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onVerifyPressed;
  final bool? cardInWallet;
  final bool _skeleton;

  const CommonDebitCardMini({
    super.key,
    required this.title,
    required this.subtitle,
    this.onVerifyPressed,
    this.cardInWallet,
  }) : _skeleton = false;

  const CommonDebitCardMini.skeleton({super.key})
    : title = '',
      subtitle = '',
      cardInWallet = false,
      onVerifyPressed = null,
      _skeleton = true;

  @override
  Widget build(BuildContext context) {
    if (_skeleton) return _buildSkeleton();

    final platformName = context.theme.platform;
    final googleOrAppleWallet = (platformName == TargetPlatform.android)
        ? 'Google Wallet'
        : 'Apple Wallet';

    return Container(
      padding: EdgeInsets.all(CommonDimens.s3),
      decoration: BoxDecoration(
        color: context.theme.colors.surfaceSoft,
        borderRadius: CommonDimens.r3,
      ),

      child: Column(
        spacing: CommonDimens.s3,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/illustrations/card-mini.svg',
                package: 'common_ui',
                width: 60,
                height: 40,
                fit: BoxFit.contain,
              ),

              SizedBox(width: CommonDimens.s2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.theme.textStyles.body1),
                  Text(
                    subtitle,
                    style: context.theme.textStyles.caption1.copyWith(
                      color: context.theme.colors.textSecondary,
                    ),
                  ),
                ],
              ),

              Spacer(),

              if (cardInWallet != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: CommonDimens.s2,
                    vertical: CommonDimens.s1,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.theme.colors.border),
                    borderRadius: CommonDimens.rFull,
                  ),
                  child: Text(
                    cardInWallet! ? 'In $googleOrAppleWallet' : 'Not in wallet',
                    style: context.theme.textStyles.caption1.copyWith(
                      color: context.theme.colors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),

          if (onVerifyPressed != null)
            CommonVerifyIdentityCard(onStartPressed: onVerifyPressed),
        ],
      ),
    );
  }

  Widget _buildSkeleton() {
    return Padding(
      padding: EdgeInsets.all(CommonDimens.s3),
      child: Row(
        children: [
          CommonBone(width: 60, height: 40, borderRadius: 8),
          SizedBox(width: CommonDimens.s2),
          Expanded(child: CommonBone(width: double.infinity, height: 14)),
        ],
      ),
    );
  }
}
