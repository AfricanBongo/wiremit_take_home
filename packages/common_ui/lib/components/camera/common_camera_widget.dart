import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

/// Camera preview container with a document framing guide overlay.
/// Shows corner brackets to guide the user to position the document correctly.
///
/// [child] is typically the camera preview widget, a placeholder image, or a loading indicator.
class CommonCameraWidget extends StatelessWidget {
  final Widget child;

  /// Corner bracket thickness
  final double _bracketStroke;

  /// Corner bracket length as a fraction of the container's shorter dimension
  final double _bracketLengthFraction;

  /// Aspect ratio of the camera preview area
  final double _aspectRatio;

  /// For document capture with rectangular corner brackets
  const CommonCameraWidget.document({
    super.key,
    required this.child,
  })  : _bracketStroke = 3.0,
        _bracketLengthFraction = 0.12,
        _aspectRatio = 4 / 3;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return ClipRRect(
      borderRadius: CommonDimens.r3,
      child: AspectRatio(
        aspectRatio: _aspectRatio,
        child: Stack(
          fit: StackFit.expand,
          children: [
            child,
            // Corner brackets overlay
            CustomPaint(
              painter: _DocumentFramePainter(
                color: colors.onPrimary,
                strokeWidth: _bracketStroke,
                lengthFraction: _bracketLengthFraction,
                cornerRadius: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Paints L-shaped corner brackets for the document framing guide
class _DocumentFramePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double lengthFraction;
  final double cornerRadius;

  _DocumentFramePainter({
    required this.color,
    required this.strokeWidth,
    required this.lengthFraction,
    required this.cornerRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final bracketLength = min(size.width, size.height) * lengthFraction;
    final inset = strokeWidth / 2 + 12;

    _drawCorner(canvas, paint, Offset(inset, inset), bracketLength,
        topLeft: true);
    _drawCorner(canvas, paint, Offset(size.width - inset, inset),
        bracketLength,
        topRight: true);
    _drawCorner(canvas, paint, Offset(inset, size.height - inset),
        bracketLength,
        bottomLeft: true);
    _drawCorner(
        canvas,
        paint,
        Offset(size.width - inset, size.height - inset),
        bracketLength,
        bottomRight: true);
  }

  void _drawCorner(
    Canvas canvas,
    Paint paint,
    Offset origin,
    double length, {
    bool topLeft = false,
    bool topRight = false,
    bool bottomLeft = false,
    bool bottomRight = false,
  }) {
    final path = Path();

    if (topLeft) {
      path.moveTo(origin.dx, origin.dy + length);
      path.lineTo(origin.dx, origin.dy + cornerRadius);
      path.quadraticBezierTo(
          origin.dx, origin.dy, origin.dx + cornerRadius, origin.dy);
      path.lineTo(origin.dx + length, origin.dy);
    } else if (topRight) {
      path.moveTo(origin.dx - length, origin.dy);
      path.lineTo(origin.dx - cornerRadius, origin.dy);
      path.quadraticBezierTo(
          origin.dx, origin.dy, origin.dx, origin.dy + cornerRadius);
      path.lineTo(origin.dx, origin.dy + length);
    } else if (bottomLeft) {
      path.moveTo(origin.dx, origin.dy - length);
      path.lineTo(origin.dx, origin.dy - cornerRadius);
      path.quadraticBezierTo(
          origin.dx, origin.dy, origin.dx + cornerRadius, origin.dy);
      path.lineTo(origin.dx + length, origin.dy);
    } else if (bottomRight) {
      path.moveTo(origin.dx - length, origin.dy);
      path.lineTo(origin.dx - cornerRadius, origin.dy);
      path.quadraticBezierTo(
          origin.dx, origin.dy, origin.dx, origin.dy - cornerRadius);
      path.lineTo(origin.dx, origin.dy - length);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_DocumentFramePainter oldDelegate) =>
      color != oldDelegate.color || strokeWidth != oldDelegate.strokeWidth;
}
