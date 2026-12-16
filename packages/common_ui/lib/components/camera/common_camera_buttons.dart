import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

/// Large circular capture button used for taking photos.
/// Matches the Figma design: a filled circle with a white ring border.
class CommonCameraCaptureButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final double size;

  const CommonCameraCaptureButton({
    super.key,
    this.onPressed,
    this.size = 72,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return GestureDetector(
      onTap: onPressed,
      child: Semantics(
        label: 'Take photo',
        button: true,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: colors.primary,
              width: 3,
            ),
          ),
          padding: const EdgeInsets.all(CommonDimens.s1),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary,
            ),
          ),
        ),
      ),
    );
  }
}

/// Outlined circular button for flipping the camera.
class CommonCameraFlipButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CommonCameraFlipButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return GestureDetector(
      onTap: onPressed,
      child: Semantics(
        label: 'Flip camera',
        button: true,
        child: Container(
          width: CommonDimens.tWidth,
          height: CommonDimens.tHeight,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: colors.border,
              width: 1.5,
            ),
          ),
          child: Center(
            child: CommonIcon(
              CommonIcons.cameraRotate,
              color: colors.foreground,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
