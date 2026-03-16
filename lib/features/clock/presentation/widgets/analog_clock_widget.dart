import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:world_clock/core/theme/app_colors.dart';

class AnalogClockWidget extends StatelessWidget {
  const AnalogClockWidget({
    required this.dateTime,
    this.size = 120,
    super.key,
  });

  final DateTime dateTime;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AnalogClockPainter(
          dateTime: dateTime,
          faceColor: isDark ? AppColors.clockFaceDark : AppColors.clockFace,
          handColor: isDark ? AppColors.clockHandDark : AppColors.clockHand,
          secondHandColor: AppColors.clockSecondHand,
          tickColor: isDark ? AppColors.clockHandDark : AppColors.clockHand,
        ),
      ),
    );
  }
}

class _AnalogClockPainter extends CustomPainter {
  _AnalogClockPainter({
    required this.dateTime,
    required this.faceColor,
    required this.handColor,
    required this.secondHandColor,
    required this.tickColor,
  });

  final DateTime dateTime;
  final Color faceColor;
  final Color handColor;
  final Color secondHandColor;
  final Color tickColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw face
    final facePaint = Paint()
      ..color = faceColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, facePaint);

    // Draw border
    final borderPaint = Paint()
      ..color = handColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius - 1, borderPaint);

    // Draw hour markers
    final tickPaint = Paint()
      ..color = tickColor
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 12; i++) {
      final angle = (i * 30 - 90) * math.pi / 180;
      final isMainHour = i % 3 == 0;
      final innerRadius = radius * (isMainHour ? 0.75 : 0.82);
      final outerRadius = radius * 0.9;

      canvas.drawLine(
        Offset(
          center.dx + innerRadius * math.cos(angle),
          center.dy + innerRadius * math.sin(angle),
        ),
        Offset(
          center.dx + outerRadius * math.cos(angle),
          center.dy + outerRadius * math.sin(angle),
        ),
        tickPaint..strokeWidth = isMainHour ? 2.5 : 1.5,
      );
    }

    // Hour hand
    final hourAngle =
        ((dateTime.hour % 12) + dateTime.minute / 60) * 30 - 90;
    _drawHand(
      canvas,
      center,
      hourAngle * math.pi / 180,
      radius * 0.5,
      3.5,
      handColor,
    );

    // Minute hand
    final minuteAngle =
        (dateTime.minute + dateTime.second / 60) * 6 - 90;
    _drawHand(
      canvas,
      center,
      minuteAngle * math.pi / 180,
      radius * 0.7,
      2.5,
      handColor,
    );

    // Second hand
    final secondAngle = dateTime.second * 6 - 90;
    _drawHand(
      canvas,
      center,
      secondAngle * math.pi / 180,
      radius * 0.75,
      1,
      secondHandColor,
    );

    // Center dot
    final centerDotPaint = Paint()
      ..color = secondHandColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3, centerDotPaint);
  }

  void _drawHand(
    Canvas canvas,
    Offset center,
    double angle,
    double length,
    double width,
    Color color,
  ) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      center,
      Offset(
        center.dx + length * math.cos(angle),
        center.dy + length * math.sin(angle),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_AnalogClockPainter oldDelegate) {
    return oldDelegate.dateTime.second != dateTime.second;
  }
}
