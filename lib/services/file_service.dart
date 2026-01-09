import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import '../models/shape_model.dart';

class FileService {
  static Future<String?> saveDrawing(List<DrawingShape> shapes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final file = File('${directory.path}/drawing_$timestamp.drw');
      
      final data = {
        'version': 1,
        'timestamp': timestamp,
        'shapes': shapes.map((s) => s.toJson()).toList(),
      };
      
      await file.writeAsString(jsonEncode(data));
      return file.path;
    } catch (e) {
      print('Error saving: $e');
      return null;
    }
  }

  static Future<List<DrawingShape>?> loadDrawing() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['drw'],
      );

      if (result != null) {
        final file = File(result.files.single.path!);
        final content = await file.readAsString();
        final data = jsonDecode(content);
        
        final shapes = (data['shapes'] as List)
            .map((json) => DrawingShape.fromJson(json))
            .toList();
        
        return shapes;
      }
    } catch (e) {
      print('Error loading: $e');
    }
    return null;
  }

  static Future<String?> exportImage(
    GlobalKey canvasKey,
    String format,
  ) async {
    try {
      RenderRepaintBoundary boundary =
          canvasKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      
      if (byteData != null) {
        final directory = await getApplicationDocumentsDirectory();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final extension = format == 'png' ? 'png' : 'jpg';
        final file = File('${directory.path}/drawing_$timestamp.$extension');
        await file.writeAsBytes(byteData.buffer.asUint8List());
        return file.path;
      }
    } catch (e) {
      print('Error exporting: $e');
    }
    return null;
  }
}