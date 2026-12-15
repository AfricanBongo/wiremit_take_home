import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_theme.dart';

enum CommonButtonSize {
  regular,
  small,
}

class CommonPrimaryButton extends StatelessWidget {
  final String text;
  final CommonIcons? icon;
  final VoidCallback? onPressed;
  final CommonButtonSize size;
  final String? tooltip;
  final String? semanticLabel;
  final Color? iconColor;
  final bool _iconOnly;

  const CommonPrimaryButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.size = CommonButtonSize.regular,
    this.tooltip,
    this.semanticLabel,
  }) : iconColor = null,
       _iconOnly = false;

  const CommonPrimaryButton.icon({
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
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.disabledBg;
        return colors.primary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.disabledFg;
        return colors.onPrimary;
      }),
      textStyle: WidgetStatePropertyAll(context.theme.textStyles.button),
    );

    Widget button;

    if (_iconOnly) {
      button = IconButton.filled(
        style: style,
        onPressed: onPressed,
        tooltip: tooltip,
        icon: CommonIcon(icon!, color: iconColor ?? colors.onPrimary),
      );
    } else if (icon != null) {
      button = FilledButton.icon(
        style: style,
        onPressed: onPressed,
        label: Text(text),
        icon: CommonIcon(icon!, color: colors.onPrimary),
      );
    } else {
      button = FilledButton(style: style, onPressed: onPressed, child: Text(text));
    }

    if (semanticLabel != null) {
      return Semantics(label: semanticLabel, button: true, child: button);
    }
    return button;
  }
}
