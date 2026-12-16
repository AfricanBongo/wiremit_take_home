import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

/// Camera preview container with a face oval overlay, dimmed surround, and progress arc.
/// Used for the liveness/selfie check screen.
///
/// [progress] drives the green arc around the oval (0.0 → 1.0).
class CommonFaceOvalWidget extends StatelessWidget {
  final Widget child;
  final double progress;

  const CommonFaceOvalWidget({
    super.key,
    required this.child,
    this.progress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return ClipRRect(
      borderRadius: CommonDimens.r3,
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          fit: StackFit.expand,
          children: [
            child,
            // Dimmed overlay with oval cutout so user focuses on the face area
            CustomPaint(
              painter: _FaceOvalPainter(
                ovalColor: colors.onPrimary,
                progressColor: colors.primary,
                dimColor: Colors.black.withValues(alpha: 0.5),
                progress: progress,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FaceOvalPainter extends CustomPainter {
  final Color ovalColor;
  final Color progressColor;
  final Color dimColor;
  final double progress;

  _FaceOvalPainter({
    required this.ovalColor,
    required this.progressColor,
    required this.dimColor,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ovalWidth = size.width * 0.6;
    final ovalHeight = size.height * 0.75;
    final rect = Rect.fromCenter(
      center: center,
      width: ovalWidth,
      height: ovalHeight,
    );

    // Dimmed overlay outside the oval
    final dimPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addOval(rect)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(dimPath, Paint()..color = dimColor);

    // White oval border
    final ovalPaint = Paint()
      ..color = ovalColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;
    canvas.drawOval(rect, ovalPaint);

    // Green progress arc
    if (progress > 0) {
      final arcPaint = Paint()
        ..color = progressColor
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final sweepAngle = 2 * pi * progress;
      canvas.drawArc(rect, -pi / 2, sweepAngle, false, arcPaint);
    }
  }

  @override
  bool shouldRepaint(_FaceOvalPainter oldDelegate) =>
      progress != oldDelegate.progress ||
      ovalColor != oldDelegate.ovalColor ||
      dimColor != oldDelegate.dimColor;
}
