import 'package:material_ui/material_ui.dart';
import '../../anim/common_skeleton.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../../utils/formatters.dart';
import '../buttons/common_buttons.dart';

class CommonAmountDisplay extends StatelessWidget {
  final int amount;
  final VoidCallback? onRefreshPressed;
  final VoidCallback? onSendPressed;
  final VoidCallback? onDepositPressed;
  final bool _skeleton;

  const CommonAmountDisplay({
    super.key,
    required this.amount,
    this.onRefreshPressed,
    this.onSendPressed,
    this.onDepositPressed,
  }) : _skeleton = false;

  const CommonAmountDisplay.skeleton({super.key})
      : amount = 0,
        onRefreshPressed = null,
        onSendPressed = null,
        onDepositPressed = null,
        _skeleton = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: CommonDimens.s4,
        right: CommonDimens.s4,
        top: CommonDimens.s2,
        bottom: CommonDimens.s4,
      ),
      decoration: BoxDecoration(
        borderRadius: CommonDimens.r3,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [context.theme.colors.surface, context.theme.colors.surface0],
          stops: [0.52, 1],
        ),
      ),
      child: _skeleton ? _buildSkeleton() : _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text('Available balance', style: context.theme.textStyles.body1),
            ),
            CommonPlainButton.icon(
              icon: CommonIcons.arrowClockwise,
              onPressed: onRefreshPressed,
            ),
          ],
        ),

        Text(
          CurrencyFormatter.format(amount),
          style: context.theme.textStyles.display.copyWith(
            color: context.theme.colors.primary,
          ),
        ),
        Text(
          'Updated just now',
          style: context.theme.textStyles.caption1.copyWith(
            color: context.theme.colors.textSecondary,
          ),
        ),

        SizedBox(height: CommonDimens.s6),
        Row(
          spacing: CommonDimens.s2,
          children: [
            Flexible(
              child: CommonPrimaryButton(
                text: 'Send',
                icon: CommonIcons.arrowUp,
                onPressed: onSendPressed,
              ),
            ),
            Flexible(
              child: CommonSecondaryButton(
                text: 'Deposit',
                icon: CommonIcons.plus,
                onPressed: onDepositPressed,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: CommonDimens.s3,
      children: [
        CommonBone(width: 120, height: 14),
        CommonBone(width: 180, height: 28),
        Row(
          spacing: CommonDimens.s2,
          children: [
            CommonBone(width: 90, height: 44, borderRadius: 10),
            CommonBone(width: 100, height: 44, borderRadius: 10),
          ],
        ),
      ],
    );
  }
}
