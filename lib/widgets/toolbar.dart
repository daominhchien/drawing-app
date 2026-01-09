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
                _buildColorPicker(context, 'Tô', fillColor, onFillColorChanged),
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
                  label: const Text('Lưu'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                ElevatedButton.icon(
                  onPressed: onLoad,
                  icon: const Icon(Icons.folder_open, size: 18),
                  label: const Text('Mở'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
                ElevatedButton.icon(
                  onPressed: onExportPNG,
                  icon: const Icon(Icons.image, size: 18),
                  label: const Text('PNG'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                ),
                ElevatedButton.icon(
                  onPressed: onExportJPEG,
                  icon: const Icon(Icons.image, size: 18),
                  label: const Text('JPEG'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                ),
                ElevatedButton.icon(
                  onPressed: onClear,
                  icon: const Icon(Icons.delete_sweep, size: 18),
                  label: const Text('Xóa hết'),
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

  Widget _buildColorPicker(BuildContext context, String label, Color color, Function(Color) onChanged) {
    return InkWell(
      onTap: () async {
        final newColor = await showDialog<Color>(
          context: context,
          builder: (context) => ColorPickerDialog(initialColor: color),
        );
        if (newColor != null) onChanged(newColor);
      },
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
    );
  }
}

class ColorPickerDialog extends StatelessWidget {
  final Color initialColor;
  const ColorPickerDialog({Key? key, required this.initialColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Chọn màu'),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          Colors.black, Colors.white, Colors.red, Colors.green,
          Colors.blue, Colors.yellow, Colors.orange, Colors.purple,
          Colors.pink, Colors.brown, Colors.grey, Colors.cyan,
          Colors.teal, Colors.indigo, Colors.lime,
        ].map((color) => InkWell(
          onTap: () => Navigator.pop(context, color),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(
                color: color == initialColor ? Colors.black : Colors.grey,
                width: color == initialColor ? 3 : 1,
              ),
            ),
            child: color == initialColor 
                ? const Icon(Icons.check, color: Colors.white, size: 30) 
                : null,
          ),
        )).toList(),
      ),
    );
  }
}