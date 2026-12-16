import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

/// Shows a bottom sheet explaining that camera access was denied.
/// Returns `true` if the user chose to open system settings.
Future<bool> showCameraPermissionDeniedSheet(BuildContext context) async {
  final openedSettings = await showModalBottomSheet<bool>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
    ),
    builder: (context) {
      final colors = context.theme.colors;
      final textStyles = context.theme.textStyles;

      return Padding(
        padding: const EdgeInsets.all(CommonDimens.pScreen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.borderStrong,
                  borderRadius: CommonDimens.rFull,
                ),
              ),
            ),
            const SizedBox(height: CommonDimens.s4),
            Text(
              'Camera access denied',
              style: textStyles.title,
            ),
            const SizedBox(height: CommonDimens.s3),
            Text(
              'Camera permission was denied. You can enable it in your device '
              'settings, or use "Upload a file" to continue without the camera.',
              style: textStyles.body1.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const SizedBox(height: CommonDimens.s6),
            SizedBox(
              width: double.infinity,
              child: CommonPrimaryButton(
                text: 'Open settings',
                onPressed: () {
                  openAppSettings();
                  context.router.pop(true);
                },
              ),
            ),
            const SizedBox(height: CommonDimens.s2),
            SizedBox(
              width: double.infinity,
              child: CommonPlainButton(
                text: 'Upload a file instead',
                onPressed: () => context.router.pop(false),
              ),
            ),
            const SizedBox(height: CommonDimens.s2),
          ],
        ),
      );
    },
  );

  return openedSettings ?? false;
}
