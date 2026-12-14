import 'dart:ui';
import 'package:material_ui/material_ui.dart';

class CommonDashedBoxBorder extends BoxBorder {
  final Color color;
  final double width;
  final double dashLength;
  final double dashGap;

  const CommonDashedBoxBorder({
    this.color = Colors.black,
    this.width = 1.0,
    this.dashLength = 6.0,
    this.dashGap = 4.0,
  });

  @override
  BorderSide get bottom => BorderSide(color: color, width: width);

  @override
  BorderSide get top => BorderSide(color: color, width: width);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  @override
  bool get isUniform => true;

  @override
  void paint(
      Canvas canvas,
      Rect rect, {
        TextDirection? textDirection,
        BoxShape shape = BoxShape.rectangle,
        BorderRadius? borderRadius,
      }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;

    final path = Path();
    if (shape == BoxShape.circle) {
      path.addOval(rect);
    } else if (borderRadius != null) {
      path.addRRect(borderRadius.toRRect(rect));
    } else {
      path.addRect(rect);
    }

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + dashLength),
          paint,
        );
        distance += dashLength + dashGap;
      }
    }
  }

  @override
  ShapeBorder scale(double t) => this;
}