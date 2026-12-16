import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

/// Read-only chip used for showing capture tips (e.g. "No glare", "In focus").
/// Styled as an outlined pill with optional check icon for completed state.
class CommonCheckChip extends StatelessWidget {
  final String label;
  final bool isChecked;

  const CommonCheckChip({
    super.key,
    required this.label,
    this.isChecked = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final textStyles = context.theme.textStyles;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: CommonDimens.s2,
        vertical: CommonDimens.s1,
      ),
      decoration: BoxDecoration(
        color: isChecked ? colors.primarySoft : Colors.transparent,
        borderRadius: CommonDimens.rFull,
        border: Border.all(
          color: isChecked ? colors.primary : colors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isChecked) ...[
            CommonIcon(
              CommonIcons.check,
              color: colors.primary,
              size: 16,
            ),
            const SizedBox(width: CommonDimens.s1),
          ],
          Text(
            label,
            style: textStyles.caption1.copyWith(
              color: isChecked ? colors.primary : colors.foregroundMuted,
            ),
          ),
        ],
      ),
    );
  }
}
