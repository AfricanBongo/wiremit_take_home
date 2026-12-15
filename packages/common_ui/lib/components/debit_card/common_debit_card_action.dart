import 'package:material_ui/material_ui.dart';

import '../../icons/common_icons.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../buttons/common_primary_button.dart';

class CommonDebitCardAction extends StatelessWidget {
  final String label;
  final CommonIcons icon;
  final VoidCallback? onActionPressed;

  const CommonDebitCardAction({
    super.key,
    required this.label,
    required this.icon,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onActionPressed,
      child: Column(
        spacing: CommonDimens.s2,
        children: [
          AbsorbPointer(
            child: CommonPrimaryButton.icon(
              icon: icon,
              // Control active and disabled state of the button using the callback
              onPressed: onActionPressed,
            ),
          ),
          Text(
            label,
            style: context.theme.textStyles.button.copyWith(
              color: onActionPressed == null
                  ? context.theme.colors.disabledFg
                  : context.theme.colors.primary,
            ),
          ),
        ],
      ),
    );
    ;
  }
}
