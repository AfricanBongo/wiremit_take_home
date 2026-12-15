import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

import 'package:material_ui/material_ui.dart';

enum CommonChipSize { regular, small }

enum CommonChipStatus { warning, error, success }

class CommonStatusChip extends StatelessWidget {
  final String label;
  final CommonChipStatus status;
  final CommonChipSize? size;

  const CommonStatusChip({
    super.key,
    required this.label,
    required this.status,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = status == CommonChipStatus.warning
        ? context.theme.colors.warning
        : status == CommonChipStatus.error
        ? context.theme.colors.errorSoft
        : context.theme.colors.successSoft;

    final foregroundColor = status == CommonChipStatus.warning
        ? context.theme.colors.onWarning
        : status == CommonChipStatus.error
        ? context.theme.colors.onErrorSoft
        : context.theme.colors.onSuccessSoft;

    final horizontalPadding = size == CommonChipSize.regular
        ? CommonDimens.s2
        : CommonDimens.s1;

    final verticalPadding = size == CommonChipSize.regular
        ? CommonDimens.s1
        : CommonDimens.s0;

    final textStyle = size == CommonChipSize.regular
        ? context.theme.textStyles.caption1
        : context.theme.textStyles.caption2;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: CommonDimens.rFull,
      ),
      child: Text(label, style: textStyle.copyWith(color: foregroundColor)),
    );
  }
}
