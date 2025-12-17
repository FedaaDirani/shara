import 'package:flutter/material.dart';

class ProgressChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        colors: [
          Color(0xffF5A623),
          Color(0xffF76C6C),
          Color(0xffA87FF3),
          Color(0xff4A90E2),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final Paint fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xffF7F5F7), // 25% opacity

          Color(0xFFF7F5F7), // fade to transparent
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final Path curvePath = Path();
    final Path fillPath = Path();

    curvePath.moveTo(0, size.height * 1.05);
    curvePath.cubicTo(
      size.width * 0.55,
      size.height * 0.99,
      size.width * 0.55,
      size.height * 0.25,
      size.width * 0.99, // طولو
      size.height * 0.30, //بدايتو
    );

    // تعبئة اللون تحت المنحنى
    fillPath.addPath(curvePath, Offset.zero);
    fillPath.lineTo(size.width * 0.99, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(curvePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
