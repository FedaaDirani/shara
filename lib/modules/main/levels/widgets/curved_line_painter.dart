import 'package:flutter/material.dart';

class SingleCurvedLinePainter extends CustomPainter {
  final List<double> iconCenterYs;
  final double iconCenterX;
  final int completedIndex;
  final int inProgressIndex;
  final Color baseColor;
  final Color progressColor;
  final bool isRtl;

  SingleCurvedLinePainter({
    required this.iconCenterYs,
    required this.iconCenterX,
    required this.completedIndex,
    required this.inProgressIndex,
    required this.baseColor,
    required this.progressColor,
    this.isRtl = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (iconCenterYs.isEmpty || iconCenterYs.length < 2) return;

    final path = Path();
    final double iconRadius = 20.0;
    const double horizontalCurveOffset = 27.0;

    for (int i = 0; i < iconCenterYs.length - 1; i++) {
      final double startX = iconCenterX;
      final double startY = iconCenterYs[i] + iconRadius;
      final double endX = iconCenterX;
      final double endY = iconCenterYs[i + 1] - iconRadius;
      if (isRtl) {
        canvas.translate(size.width, 0);
        canvas.scale(-1, 1);
      }

      final double controlX1 =
          iconCenterX + horizontalCurveOffset; // البطن الأول
      final double controlY1 = startY + (endY - startY) / 4;

      final double controlX2 =
          iconCenterX - horizontalCurveOffset; // البطن الثاني (انعكاس)
      final double controlY2 = startY + 3 * (endY - startY) / 4;

      path.moveTo(startX, startY);
      path.quadraticBezierTo(
        controlX1,
        controlY1,
        startX,
        startY + (endY - startY) / 2,
      );
      path.quadraticBezierTo(controlX2, controlY2, endX, endY);
    }

    // رسم الخط الأساسي
    final basePaint = Paint()
      ..color = baseColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, basePaint);

    // رسم تقدم الأقسام
    final pathMetrics = path.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;

    final totalLength = pathMetrics.fold<double>(
      0.0,
      (sum, m) => sum + m.length,
    );
    final totalSegments = iconCenterYs.length - 1;
    double progressLength = 0.0;

    if (completedIndex >= 0) {
      final completedSegments = (completedIndex + 1).clamp(0, totalSegments);
      progressLength += (completedSegments / totalSegments) * totalLength;
    }

    if (inProgressIndex >= 0 && inProgressIndex < totalSegments) {
      progressLength += (0.5 / totalSegments) * totalLength;
    }

    if (progressLength <= 0) return;

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    double remainingToDraw = progressLength;
    for (final metric in pathMetrics) {
      if (remainingToDraw <= 0) break;
      final extractLen = remainingToDraw < metric.length
          ? remainingToDraw
          : metric.length;
      final sub = metric.extractPath(0.0, extractLen);
      canvas.drawPath(sub, progressPaint);
      remainingToDraw -= extractLen;
    }
  }

  @override
  bool shouldRepaint(covariant SingleCurvedLinePainter oldDelegate) {
    return oldDelegate.iconCenterYs != iconCenterYs ||
        oldDelegate.iconCenterX != iconCenterX ||
        oldDelegate.completedIndex != completedIndex ||
        oldDelegate.inProgressIndex != inProgressIndex ||
        oldDelegate.baseColor != baseColor ||
        oldDelegate.progressColor != progressColor;
  }
}
