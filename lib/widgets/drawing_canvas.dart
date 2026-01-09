import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class DrawingCanvas extends CustomPainter {
  final List<DrawingShape> shapes;

  DrawingCanvas(this.shapes);

  @override
  void paint(Canvas canvas, Size size) {
    for (var shape in shapes) {
      final paint = Paint()
        ..color = shape.strokeColor
        ..strokeWidth = shape.strokeWidth
        ..style = PaintingStyle.stroke;

      final fillPaint = Paint()
        ..color = shape.fillColor
        ..style = PaintingStyle.fill;

      switch (shape.type) {
        case ShapeType.point:
          canvas.drawCircle(shape.startPoint, shape.strokeWidth, fillPaint);
          break;

        case ShapeType.line:
          canvas.drawLine(shape.startPoint, shape.endPoint, paint);
          break;

        case ShapeType.rectangle:
          final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
          if (shape.enableFill) {
            canvas.drawRect(rect, fillPaint);
          }
          canvas.drawRect(rect, paint);
          break;

        case ShapeType.square:
          final diff = shape.endPoint - shape.startPoint;
          final size = diff.distance / 1.414;
          final rect = Rect.fromLTWH(
            shape.startPoint.dx,
            shape.startPoint.dy,
            size,
            size,
          );
          if (shape.enableFill) {
            canvas.drawRect(rect, fillPaint);
          }
          canvas.drawRect(rect, paint);
          break;

        case ShapeType.circle:
          final center = (shape.startPoint + shape.endPoint) / 2;
          final radius = (shape.endPoint - shape.startPoint).distance / 2;
          if (shape.enableFill) {
            canvas.drawCircle(center, radius, fillPaint);
          }
          canvas.drawCircle(center, radius, paint);
          break;

        case ShapeType.ellipse:
          final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
          if (shape.enableFill) {
            canvas.drawOval(rect, fillPaint);
          }
          canvas.drawOval(rect, paint);
          break;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}