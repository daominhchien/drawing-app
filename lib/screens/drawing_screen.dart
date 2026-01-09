import 'package:flutter/material.dart';
import '../models/shape_model.dart';
import '../services/file_service.dart';
import '../widgets/drawing_canvas.dart';
import '../widgets/toolbar.dart';

class DrawingScreen extends StatefulWidget {
  const DrawingScreen({Key? key}) : super(key: key);

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  final List<DrawingShape> _shapes = [];
  final GlobalKey _canvasKey = GlobalKey();
  
  ShapeType _selectedTool = ShapeType.line;
  bool _isEraserMode = false;
  Color _strokeColor = Colors.black;
  Color _fillColor = Colors.blue;
  double _strokeWidth = 2.0;
  bool _enableFill = false;
  
  Offset? _startPoint;
  Offset? _currentPoint;

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _startPoint = details.localPosition;
      _currentPoint = details.localPosition;
      
      if (_isEraserMode) {
        final shapeIndex = _findShapeAtPosition(details.localPosition);
        if (shapeIndex != -1) {
          _shapes.removeAt(shapeIndex);
        }
        return;
      }
      
      if (_selectedTool == ShapeType.point) {
        _shapes.add(DrawingShape(
          type: ShapeType.point,
          startPoint: _startPoint!,
          endPoint: _startPoint!,
          strokeColor: _strokeColor,
          fillColor: _fillColor,
          strokeWidth: _strokeWidth,
          enableFill: _enableFill,
        ));
      }
    });
  }

  int _findShapeAtPosition(Offset position) {
    for (int i = _shapes.length - 1; i >= 0; i--) {
      final shape = _shapes[i];
      
      switch (shape.type) {
        case ShapeType.point:
          final distance = (position - shape.startPoint).distance;
          if (distance <= shape.strokeWidth + 10) return i;
          break;
          
        case ShapeType.line:
          if (_isPointNearLine(position, shape.startPoint, shape.endPoint, shape.strokeWidth + 10)) {
            return i;
          }
          break;
          
        case ShapeType.rectangle:
        case ShapeType.square:
          final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
          if (rect.contains(position)) return i;
          break;
          
        case ShapeType.circle:
          final center = (shape.startPoint + shape.endPoint) / 2;
          final radius = (shape.endPoint - shape.startPoint).distance / 2;
          final distance = (position - center).distance;
          if (distance <= radius + 10) return i;
          break;
          
        case ShapeType.ellipse:
          final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
          final center = rect.center;
          final rx = rect.width / 2;
          final ry = rect.height / 2;
          final normalized = 
              ((position.dx - center.dx) * (position.dx - center.dx)) / (rx * rx) +
              ((position.dy - center.dy) * (position.dy - center.dy)) / (ry * ry);
          if (normalized <= 1.2) return i;
          break;
      }
    }
    return -1;
  }

  bool _isPointNearLine(Offset point, Offset lineStart, Offset lineEnd, double threshold) {
    final dx = lineEnd.dx - lineStart.dx;
    final dy = lineEnd.dy - lineStart.dy;
    final length = dx * dx + dy * dy;
    
    if (length == 0) return (point - lineStart).distance <= threshold;
    
    final t = ((point.dx - lineStart.dx) * dx + (point.dy - lineStart.dy) * dy) / length;
    final clampedT = t.clamp(0.0, 1.0);
    
    final closestPoint = Offset(
      lineStart.dx + clampedT * dx,
      lineStart.dy + clampedT * dy,
    );
    
    return (point - closestPoint).distance <= threshold;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_selectedTool != ShapeType.point && !_isEraserMode) {
      setState(() {
        _currentPoint = details.localPosition;
      });
    }
  }

  void _onPanEnd(DragEndDetails details) {
    if (_startPoint != null && _currentPoint != null && 
        _selectedTool != ShapeType.point && !_isEraserMode) {
      setState(() {
        _shapes.add(DrawingShape(
          type: _selectedTool,
          startPoint: _startPoint!,
          endPoint: _currentPoint!,
          strokeColor: _strokeColor,
          fillColor: _fillColor,
          strokeWidth: _strokeWidth,
          enableFill: _enableFill,
        ));
        _startPoint = null;
        _currentPoint = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng Vẽ'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Toolbar(
            selectedTool: _isEraserMode ? null : _selectedTool,
            isEraserMode: _isEraserMode,
            strokeColor: _strokeColor,
            fillColor: _fillColor,
            strokeWidth: _strokeWidth,
            enableFill: _enableFill,
            onToolSelected: (tool) {
              setState(() {
                _selectedTool = tool;
                _isEraserMode = false;
              });
            },
            onEraserSelected: () {
              setState(() {
                _isEraserMode = true;
              });
            },
            onStrokeColorChanged: (color) => setState(() => _strokeColor = color),
            onFillColorChanged: (color) => setState(() => _fillColor = color),
            onStrokeWidthChanged: (width) => setState(() => _strokeWidth = width),
            onEnableFillChanged: (enabled) => setState(() => _enableFill = enabled),
            onSave: _saveDrawing,
            onLoad: _loadDrawing,
            onExportPNG: () => _exportImage('png'),
            onExportJPEG: () => _exportImage('jpeg'),
            onClear: () => setState(() => _shapes.clear()),
          ),
          Expanded(
            child: RepaintBoundary(
              key: _canvasKey,
              child: GestureDetector(
                onPanStart: _onPanStart,
                onPanUpdate: _onPanUpdate,
                onPanEnd: _onPanEnd,
                child: Container(
                  color: Colors.white,
                  child: CustomPaint(
                    painter: DrawingCanvas([
                      ..._shapes,
                      if (_startPoint != null && _currentPoint != null && 
                          _selectedTool != ShapeType.point && !_isEraserMode)
                        DrawingShape(
                          type: _selectedTool,
                          startPoint: _startPoint!,
                          endPoint: _currentPoint!,
                          strokeColor: _strokeColor,
                          fillColor: _fillColor,
                          strokeWidth: _strokeWidth,
                          enableFill: _enableFill,
                        ),
                    ]),
                    child: Container(),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[300],
            child: Text(
              _isEraserMode 
                  ? 'Chế độ: TẨY - Click vào hình để xóa | Số hình: ${_shapes.length}' 
                  : 'Chế độ: ${_selectedTool.name.toUpperCase()} | Số hình: ${_shapes.length}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveDrawing() async {
    final path = await FileService.saveDrawing(_shapes);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(path != null ? 'Đã lưu: $path' : 'Lỗi khi lưu'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _loadDrawing() async {
    final shapes = await FileService.loadDrawing();
    if (shapes != null) {
      setState(() {
        _shapes.clear();
        _shapes.addAll(shapes);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã nạp bản vẽ')),
        );
      }
    }
  }

  Future<void> _exportImage(String format) async {
    final path = await FileService.exportImage(_canvasKey, format);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(path != null ? 'Đã xuất: $path' : 'Lỗi khi xuất')),
      );
    }
  }
}