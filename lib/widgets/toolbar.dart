import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class Toolbar extends StatelessWidget {
  final ShapeType? selectedTool;
  final bool isEraserMode;
  final Color strokeColor;
  final Color fillColor;
  final double strokeWidth;
  final bool enableFill;
  final Function(ShapeType) onToolSelected;
  final VoidCallback onEraserSelected;
  final Function(Color) onStrokeColorChanged;
  final Function(Color) onFillColorChanged;
  final Function(double) onStrokeWidthChanged;
  final Function(bool) onEnableFillChanged;
  final VoidCallback onSave;
  final VoidCallback onLoad;
  final VoidCallback onExportPNG;
  final VoidCallback onExportJPEG;
  final VoidCallback onClear;

  const Toolbar({
    Key? key,
    required this.selectedTool,
    required this.isEraserMode,
    required this.strokeColor,
    required this.fillColor,
    required this.strokeWidth,
    required this.enableFill,
    required this.onToolSelected,
    required this.onEraserSelected,
    required this.onStrokeColorChanged,
    required this.onFillColorChanged,
    required this.onStrokeWidthChanged,
    required this.onEnableFillChanged,
    required this.onSave,
    required this.onLoad,
    required this.onExportPNG,
    required this.onExportJPEG,
    required this.onClear,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.grey[200],
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildToolButton(
                  context,
                  icon: Icons.auto_fix_high,
                  label: 'Tẩy',
                  isSelected: isEraserMode,
                  color: Colors.red,
                  onPressed: onEraserSelected,
                ),
                _buildToolButton(
                  context,
                  icon: Icons.circle,
                  label: 'Điểm',
                  isSelected: !isEraserMode && selectedTool == ShapeType.point,
                  onPressed: () => onToolSelected(ShapeType.point),
                ),
                _buildToolButton(
                  context,
                  icon: Icons.remove,
                  label: 'Đường',
                  isSelected: !isEraserMode && selectedTool == ShapeType.line,
                  onPressed: () => onToolSelected(ShapeType.line),
                ),
                _buildToolButton(
                  context,
                  icon: Icons.crop_square,
                  label: 'Chữ nhật',
                  isSelected: !isEraserMode && selectedTool == ShapeType.rectangle,
                  onPressed: () => onToolSelected(ShapeType.rectangle),
                ),
                _buildToolButton(
                  context,
                  icon: Icons.square,
                  label: 'Vuông',
                  isSelected: !isEraserMode && selectedTool == ShapeType.square,
                  onPressed: () => onToolSelected(ShapeType.square),
                ),
                _buildToolButton(
                  context,
                  icon: Icons.circle_outlined,
                  label: 'Tròn',
                  isSelected: !isEraserMode && selectedTool == ShapeType.circle,
                  onPressed: () => onToolSelected(ShapeType.circle),
                ),
                _buildToolButton(
                  context,
                  icon: Icons.panorama_fish_eye,
                  label: 'Ellipse',
                  isSelected: !isEraserMode && selectedTool == ShapeType.ellipse,
                  onPressed: () => onToolSelected(ShapeType.ellipse),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                    _buildColorPicker(context, 'Viền', strokeColor, onStrokeColorChanged),
                    _buildColorPicker(context, 'Tô', fillColor, onFillColorChanged, enabled: enableFill),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: enableFill,
                        onChanged: (value) => onEnableFillChanged(value ?? false),
                      ),
                      const Text('Bật tô màu'),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Độ dày: ${strokeWidth.toInt()}px'),
                  Slider(
                    value: strokeWidth,
                    min: 1,
                    max: 20,
                    divisions: 19,
                    onChanged: onStrokeWidthChanged,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 8),
            
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: onSave,
                  icon: const Icon(Icons.save, size: 18),
                  label: const Text('Lưu', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                ElevatedButton.icon(
                  onPressed: onLoad,
                  icon: const Icon(Icons.folder_open, size: 18),
                  label: const Text('Mở',style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
                ElevatedButton.icon(
                  onPressed: onExportPNG,
                  icon: const Icon(Icons.image, size: 18),
                  label: const Text('PNG',style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 213, 115, 231)),
                ),
                ElevatedButton.icon(
                  onPressed: onExportJPEG,
                  icon: const Icon(Icons.image, size: 18),
                  label: const Text('JPEG',style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 213, 115, 231)),
                ),
                ElevatedButton.icon(
                  onPressed: onClear,
                  icon: const Icon(Icons.delete_sweep, size: 18),
                  label: const Text('Xóa hết',style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? (color ?? Colors.blue) : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.black,
        padding: const EdgeInsets.all(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24),
          Text(label, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

Widget _buildColorPicker(BuildContext context, String label, Color color, Function(Color) onChanged, {bool enabled = true}) {
  return InkWell(
    onTap: enabled ? () async {
      final newColor = await showDialog<Color>(
        context: context,
        builder: (context) => ColorPickerDialog(initialColor: color),
      );
      if (newColor != null) onChanged(newColor);
    } : null,
    child: Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color,
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}
}

class ColorPickerDialog extends StatefulWidget {
  final Color initialColor;
  const ColorPickerDialog({Key? key, required this.initialColor}) : super(key: key);

  @override
  State<ColorPickerDialog> createState() => _ColorPickerDialogState();
}



class _ColorPickerDialogState extends State<ColorPickerDialog> {
  late HSVColor _currentColor;
  
  @override
  void initState() {
    super.initState();
    _currentColor = HSVColor.fromColor(widget.initialColor);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Chọn màu'),
      content: SizedBox(
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Bảng màu 2D (Saturation & Value)
            GestureDetector(
              onPanDown: (details) => _updateColorFromPosition(details.localPosition),
              onPanUpdate: (details) => _updateColorFromPosition(details.localPosition),
              child: Container(
                width: 280,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Stack(
                  children: [
                    // Gradient nền
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white,
                            HSVColor.fromAHSV(1, _currentColor.hue, 1, 1).toColor(),
                          ],
                        ),
                      ),
                    ),
                    // Lớp đen phủ lên
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black,
                          ],
                        ),
                      ),
                    ),
                    // Vòng tròn chỉ vị trí
                    Positioned(
                      left: _currentColor.saturation * 280 - 10,
                      top: (1 - _currentColor.value) * 200 - 10,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Thanh Hue ngang
            GestureDetector(
              onPanDown: (details) => _updateHue(details.localPosition.dx),
              onPanUpdate: (details) => _updateHue(details.localPosition.dx),
              child: Container(
                width: 280,
                height: 30,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFF0000), // Red
                      Color(0xFFFFFF00), // Yellow
                      Color(0xFF00FF00), // Green
                      Color(0xFF00FFFF), // Cyan
                      Color(0xFF0000FF), // Blue
                      Color(0xFFFF00FF), // Magenta
                      Color(0xFFFF0000), // Red
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: (_currentColor.hue / 360) * 280 - 2,
                      top: -2,
                      child: Container(
                        width: 4,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Preview màu
            Row(
              children: [
                const Text('Màu đã chọn: '),
                const SizedBox(width: 8),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _currentColor.toColor(),
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const Spacer(),
                // Hiển thị RGB
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('R: ${_currentColor.toColor().red}', style: const TextStyle(fontSize: 12)),
                    Text('G: ${_currentColor.toColor().green}', style: const TextStyle(fontSize: 12)),
                    Text('B: ${_currentColor.toColor().blue}', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Hủy'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, _currentColor.toColor()),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          child: const Text('OK', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  void _updateColorFromPosition(Offset position) {
    setState(() {
      final saturation = (position.dx / 280).clamp(0.0, 1.0);
      final value = 1 - (position.dy / 200).clamp(0.0, 1.0);
      _currentColor = _currentColor.withSaturation(saturation).withValue(value);
    });
  }

  void _updateHue(double dx) {
    setState(() {
      final hue = ((dx / 280) * 360).clamp(0.0, 360.0);
      _currentColor = _currentColor.withHue(hue);
    });
  }
}