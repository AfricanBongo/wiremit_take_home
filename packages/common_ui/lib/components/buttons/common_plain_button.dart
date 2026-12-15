import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_theme.dart';
import 'common_primary_button.dart';

class CommonPlainButton extends StatelessWidget {
  final String text;
  final CommonIcons? icon;
  final VoidCallback? onPressed;
  final CommonButtonSize size;
  final String? tooltip;
  final String? semanticLabel;
  final Color? iconColor;
  final bool _iconOnly;

  const CommonPlainButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.size = CommonButtonSize.regular,
    this.tooltip,
    this.semanticLabel,
  }) : iconColor = null,
       _iconOnly = false;

  const CommonPlainButton.icon({
    super.key,
    required this.icon,
    this.iconColor,
    this.onPressed,
    this.size = CommonButtonSize.regular,
    this.tooltip,
    this.semanticLabel,
  }) : text = '',
       _iconOnly = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final isSmall = size == CommonButtonSize.small;
    final buttonSize = isSmall ? 40.0 : 52.0;

    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(buttonSize, buttonSize)),
      tapTargetSize: MaterialTapTargetSize.padded,
      padding: WidgetStatePropertyAll(EdgeInsets.zero),
      backgroundColor: WidgetStatePropertyAll(Colors.transparent),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.disabledFg;
        return colors.primary;
      }),
      overlayColor: WidgetStatePropertyAll(Colors.transparent),
      textStyle: WidgetStatePropertyAll(context.theme.textStyles.button.copyWith(
        decoration: TextDecoration.underline
      )),
    );

    Widget button;

    if (_iconOnly) {
      button = IconButton(
        style: style,
        onPressed: onPressed,
        tooltip: tooltip,
        icon: CommonIcon(icon!, color: iconColor ?? colors.primary),
      );
    } else if (icon != null) {
      button = TextButton.icon(
        style: style,
        onPressed: onPressed,
        label: Text(text),
        icon: CommonIcon(icon!, color: colors.primary),
      );
    } else {
      button = TextButton(
        style: style,
        onPressed: onPressed,
        child: Text(text),
      );
    }

    if (semanticLabel != null) {
      return Semantics(label: semanticLabel, button: true, child: button);
    }
    return button;
  }
}
