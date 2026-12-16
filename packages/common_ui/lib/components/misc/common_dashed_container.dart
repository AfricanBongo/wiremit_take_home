import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../misc/common_dashed_box_border.dart';

class CommonDashedContainer extends StatelessWidget {
  final Widget? prefix;
  final String text;
  final Widget? trailing;
  final double? height;
  final double? maxWidth;
  final EdgeInsets? padding;

  const CommonDashedContainer({
    super.key,
    required this.text,
    this.prefix,
    this.trailing,
    this.height,
    this.maxWidth,
    this.padding
  });

  @override
  Widget build(BuildContext context) {
    Widget container = Container(
      height: height,
      padding: padding ?? EdgeInsets.symmetric(horizontal: CommonDimens.s3),
      decoration: BoxDecoration(
        border: CommonDashedBoxBorder(
          color: context.theme.colors.border,
        ),
        borderRadius: CommonDimens.r3,
      ),
      child: Row(
        mainAxisAlignment:
            trailing != null ? MainAxisAlignment.start : MainAxisAlignment.center,
        children: [
          if (prefix != null) ...[
            prefix!,
            SizedBox(width: CommonDimens.s3),
          ],
          Flexible(
            child: Text(
              text,
              style: context.theme.textStyles.caption1.copyWith(
                color: context.theme.colors.textSecondary,
              ),
            ),
          ),
          if (trailing != null) ...[
            SizedBox(width: CommonDimens.s3),
            trailing!,
          ],
        ],
      ),
    );

    if (maxWidth != null) {
      container = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth!),
        child: container,
      );
    }

    return container;
  }
}
