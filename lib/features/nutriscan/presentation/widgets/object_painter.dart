// presentation/widgets/object_painter.dart
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';

class ObjectPainter extends CustomPainter {
  final ui.Image image;
  final List<FoodObject> objects;

  ObjectPainter(this.image, this.objects);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // 1. Draw the Image
    // We scale the canvas to match the image's aspect ratio
    final double scale = size.width / image.width;
    canvas.scale(scale, scale);
    canvas.drawImage(image, Offset.zero, paint);

    // 2. Setup Paint for Boxes
    final boxPaint = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0 / scale; // Adjust stroke for scale

    final textStyle = TextStyle(
      color: Colors.black,
      backgroundColor: Colors.greenAccent,
      fontSize: 16 / scale,
      fontWeight: FontWeight.bold,
    );

    // 3. Draw Boxes & Labels
    for (var obj in objects) {
      // Convert normalized 0-1000 coordinates to actual pixel coordinates
      double xmin = (obj.xmin / 1000) * image.width;
      double ymin = (obj.ymin / 1000) * image.height;
      double xmax = (obj.xmax / 1000) * image.width;
      double ymax = (obj.ymax / 1000) * image.height;

      final rect = Rect.fromLTRB(xmin, ymin, xmax, ymax);
      canvas.drawRect(rect, boxPaint);

      // Draw Label
      final textSpan = TextSpan(text: " ${obj.label} ", style: textStyle);
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      // Position text above the box
      textPainter.paint(canvas, Offset(xmin, ymin - textPainter.height));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
