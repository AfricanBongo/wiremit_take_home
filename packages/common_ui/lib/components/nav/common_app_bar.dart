import 'dart:ui';

import 'package:common_ui/common_ui.dart';
import 'package:material_ui/material_ui.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;

  /// Optional widget shown below the app bar title, e.g. a stepper
  final PreferredSizeWidget? bottom;

  /// Callback to call when back button is pressed
  /// This is disregarded if [leading] is not null.
  final VoidCallback? onBackPressed;

  /// This callback also exposes the debug button.
  /// If left null then debug button is not shown.
  final VoidCallback? onDebugPressed;

  const CommonAppBar({
    super.key,
    required this.title,
    this.leading,
    this.bottom,
    this.onBackPressed,
    this.onDebugPressed,
  });

  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0;
    return Size.fromHeight(60 + bottomHeight);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      surfaceTintColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.transparent),
        ),
      ),
      leading: leading ?? CommonPlainButton.icon(
        icon: CommonIcons.arrowLeft,
        iconColor: context.theme.colors.foregroundMuted,
        onPressed: onBackPressed ?? () => Navigator.pop(context),
      ),
      // The text is automatically styled using the themes we set in common_theme.dart
      title: Text(title),
      centerTitle: false,
      bottom: bottom,
      actions: [
        if (onDebugPressed != null)
          CommonSecondaryButton.icon(
            icon: CommonIcons.bugBeetle,
            size: CommonButtonSize.small,
            onPressed: onDebugPressed,
          ),

        SizedBox(width: CommonDimens.pScreen,)
      ],
    );
  }
}
