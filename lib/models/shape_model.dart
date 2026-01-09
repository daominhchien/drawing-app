import 'dart:ui';

enum ShapeType {
  point,
  line,
  rectangle,
  square,
  circle,
  ellipse,
}

class DrawingShape {
  final ShapeType type;
  final Offset startPoint;
  final Offset endPoint;
  final Color strokeColor;
  final Color fillColor;
  final double strokeWidth;
  final bool enableFill;

  DrawingShape({
    required this.type,
    required this.startPoint,
    required this.endPoint,
    required this.strokeColor,
    required this.fillColor,
    required this.strokeWidth,
    this.enableFill = false,
  });

  Map<String, dynamic> toJson() => {
        'type': type.index,
        'startX': startPoint.dx,
        'startY': startPoint.dy,
        'endX': endPoint.dx,
        'endY': endPoint.dy,
        'strokeColor': strokeColor.value,
        'fillColor': fillColor.value,
        'strokeWidth': strokeWidth,
        'enableFill': enableFill,
      };

  factory DrawingShape.fromJson(Map<String, dynamic> json) => DrawingShape(
        type: ShapeType.values[json['type']],
        startPoint: Offset(json['startX'], json['startY']),
        endPoint: Offset(json['endX'], json['endY']),
        strokeColor: Color(json['strokeColor']),
        fillColor: Color(json['fillColor']),
        strokeWidth: json['strokeWidth'],
        enableFill: json['enableFill'] ?? false,
      );
}