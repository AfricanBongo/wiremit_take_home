import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/common_theme.dart';
import 'common_icons.dart';

/// Displays a bundled Phosphor SVG icon.
class CommonIcon extends StatelessWidget {
  const CommonIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.width,
    this.height,
    this.color,
    this.semanticLabel,
    this.fit = BoxFit.contain,
  });

  final CommonIcons icon;

  /// Default width and height when neither is overridden.
  final double? size;

  final double? width;
  final double? height;

  /// Tint for the icon. Defaults to the current theme's primary color.
  final Color? color;

  final String? semanticLabel;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? context.theme.colors.primary;
    return SvgPicture.asset(
      icon.assetPath,
      package: 'common_ui',
      width: width ?? size,
      height: height ?? size,
      fit: fit,
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
    );
  }
}
